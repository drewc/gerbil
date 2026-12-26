// The plugin for vite and rollup
import fs from 'fs';
import path from 'path';
import { fileURLToPath, pathToFileURL } from 'url';
import { compile } from './compile.js';

// With { trim: true }, a build gets a gerbil.js with only what its code can call (see
// gerbil-scheme/trim). Which that is, is only known when all the modules are there: gerbil.js
// and gerbil-rest.js load as stubs, and renderChunk puts the trimmed code in their place,
// before the bundler minifies the chunks and names them by their hash.
// With { trim: { modules: true } }, the same for the modules of :std in the build: each
// function of a module loads as a stub, and so does std-rest.js, which gets what was left out.
const RUNTIME = 'gerbil-loader: the trimmed gerbil.js';
const REST = 'gerbil-loader: the trimmed gerbil-rest.js';
const STD_REST = 'gerbil-loader: the trimmed std-rest.js';
const MODULE = 'gerbil-loader: the trimmed module ';
const stubFunction = (mark) => `function () { return ${JSON.stringify(mark)}; }`;
const stub = (mark) => `export default ${stubFunction(mark)}\n`;
// a stub as the bundler writes it, not minified: function name() { return "mark"; }
const stubIn = (mark) => new RegExp(
  String.raw`function(\s+[\w$]+)?\s*\(\s*\)\s*\{\s*return\s+${JSON.stringify(mark)};?\s*\}`, 'g');
// the stub of a module's function, by its path
const MODULE_STUB = new RegExp(
  String.raw`function(?:\s+[\w$]+)?\s*\(\s*\)\s*\{\s*return\s+"${MODULE}([^"\\]*)";?\s*\}`, 'g');

const realpath = (file) => { try { return fs.realpathSync(file); } catch { return file; } };

// export default function (...) {...}, minified: the part after `function`
function afterFunction(code, what) {
  const m = code.match(/^export\s+default\s+function\s*(?=\()/);
  if (!m || !/\}\s*;?\s*$/.test(code)) throw new Error(`gerbil-loader: ${what} is not as expected`);
  return code.slice(m[0].length).replace(/;?\s*$/, '');
}

// by its file: the trim of the gerbil-scheme that the build has, even from a bundled config
const trimTools = (dist) => import(pathToFileURL(path.join(dist, 'trim.js')).href);

// all the code of the build, without the stubs: what will run on the runtime
// functions: those of the modules of :std, by path, when they are trimmed too
async function trimFor(context, dist, functions) {
  const { trimRuntime, trimModules, missingNames } = await trimTools(dist);
  const files = [];
  const ids = new Set(context.getModuleIds());
  for (const id of ids) {
    const text = context.getModuleInfo(id)?.code;
    if (text && ![RUNTIME, REST, STD_REST].some((mark) => text.includes(mark))) files.push([id, text]);
  }
  // the modules first, as the runtime needs only what they keep: what they left out loads
  // with what the runtime left out
  const modules = functions && trimModules([...functions.values()].filter(({ id }) => ids.has(id)),
                                           files.map(([, text]) => text));
  if (modules) files.push(...modules.code);
  const source = fs.readFileSync(path.join(dist, 'trim/gerbil.js'), 'utf8');
  const { code, rest, removed } = await trimRuntime(source, files.map(([, text]) => text),
                                                    { checked: true, modules: modules?.removed });
  const missing = [...missingNames(new Set(removed), files).missing,
                   ...(modules ? missingNames(new Set(modules.removed), files).missing : [])];
  if (missing.length) {
    throw new Error(`gerbil-loader: trim left out what the code names: ${
      missing.slice(0, 10).map(([name, { files: where }]) =>
        `${name} (${[...where][0]})`).join(', ')}`);
  }
  return {
    [RUNTIME]: afterFunction(code, 'gerbil.js'), [REST]: afterFunction(rest, 'gerbil-rest.js'),
    [STD_REST]: `(){return${modules?.rest ?? '{}'}}`, modules: modules?.code
  };
}

// a module of :std (id, file) with each function as a stub, which keeps it in functions;
// null: as it is
async function stubModules(id, file, dist, functions) {
  const source = fs.readFileSync(file, 'utf8');
  const found = (await trimTools(dist)).moduleFunctions(source);
  if (!found?.length) return null;
  let code = source;
  for (const { path: name, start, end, outer } of found.toReversed()) {
    const other = functions.get(name)?.id;
    if (other !== undefined && other !== id) {
      throw new Error(`gerbil-loader: trim: the module ${name} is in ${other} and ${id}`);
    }
    functions.set(name, { id, path: name, text: source.slice(start, end), outer });
    code = code.slice(0, start) + stubFunction(MODULE + name) + code.slice(end);
  }
  return code;
}

/**
 * @param {{trim?: boolean | {modules?: boolean}, loadPath?: string[]}} [options] trim: in a
 *   build, leave out of gerbil.js what the bundle's code can't call (it goes to gerbil-rest.js,
 *   loaded only if something asks for it); { modules: true }: also out of the modules of :std
 *   (to std-rest.js). loadPath: directories of packages to import from.
 */
export default function gerbil(options = {}) {
  const { trim = false } = options;
  let building = true;                  // rollup builds; vite says which
  let dist;                             // gerbil-scheme's, when trimming
  let trimmed;                          // a promise, once per build
  // those of the modules of :std, by path; kept from build to build, as a bundler that
  // watches may not load an unchanged module again
  const functions = trim?.modules ? new Map() : undefined;
  let replaced = 0;
  return {
    name: 'gerbil-loader',
    configResolved(config) { building = config.command === 'build'; },
    async buildStart() {
      dist = undefined;
      if (trim && building) {
        // the gerbil-scheme that the code of the build imports, which may not be this one's
        const resolved = (await this.resolve('gerbil-scheme/runtime'))?.id
          ?? fileURLToPath(import.meta.resolve('gerbil-scheme/runtime'));
        dist = realpath(path.dirname(resolved.split('?')[0]));
      }
      trimmed = undefined;
      replaced = 0;
    },
    load: {
      order: 'pre',
      handler(id) {
        if (!dist) return null;
        const file = realpath(id.split('?')[0]);
        if (file === path.join(dist, 'gerbil.js')) return stub(RUNTIME);
        if (file === path.join(dist, 'gerbil-rest.js')) return stub(REST);
        if (!functions) return null;
        if (file === path.join(dist, 'std-rest.js')) return stub(STD_REST);
        // the code of a module, not its macros (std.mjs)
        const std = path.join(dist, 'std') + path.sep;
        if (file.startsWith(std) && file.endsWith('.js') && !file.endsWith('.macros.js') &&
            file !== path.join(std, 'index.js')) return stubModules(id, file, dist, functions);
        return null;
      }
    },
    async transform(source, id) {
      const file = id.split('?')[0];
      if (!file.endsWith('.ss')) return null;
      const { code, dependencies } = await compile(file, options);
      for (const file of dependencies) this.addWatchFile(file);
      return { code, map: { mappings: '' } };
    },
    async renderChunk(code) {
      if (!dist || ![RUNTIME, REST, STD_REST, MODULE].some((mark) => code.includes(mark))) return null;
      trimmed ??= trimFor(this, dist, functions);
      const texts = await trimmed;
      let result = code;
      for (const mark of [RUNTIME, REST, STD_REST]) {
        if (!result.includes(mark)) continue;
        let count = 0;
        result = result.replace(stubIn(mark), (_, name = '') => { count++; return `function${name}${texts[mark]}`; });
        if (count !== 1 || result.includes(mark)) {
          throw new Error(`gerbil-loader: the stub for ${mark.slice('gerbil-loader: the trimmed '.length)} is not as expected`);
        }
        replaced++;
      }
      if (result.includes(MODULE)) {
        result = result.replace(MODULE_STUB, (_, id) => {
          if (!texts.modules?.has(id)) throw new Error(`gerbil-loader: trim: no code for the module ${id}`);
          return `(${texts.modules.get(id)})`;
        });
        if (result.includes(MODULE)) throw new Error('gerbil-loader: the stub of a module is not as expected');
      }
      return { code: result, map: null };
    },
    generateBundle() {
      if (dist && replaced === 0) this.warn('gerbil-loader: trim: there is no gerbil.js in this build');
    }
  };
}
