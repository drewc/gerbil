// Gerbil's runtime, to run compiled modules. It has no macros and no compiler: expander.js
// and compile.js add these, and index.js has them all.
//
// Nothing here or in gerbil.js touches the global scope, and every call of createGerbil
// makes a separate Gerbil.

import program from './gerbil.js';
import { createFs } from './fs.js';
import { start } from './host.js';

/**
 * Start a new Gerbil that can run compiled modules.
 * @param {object} [options]
 * @param {(text: string) => void} [options.stdout] gets the output, instead of console.log
 * @param {(text: string) => void} [options.stderr] gets the error output
 * @param {Record<string, string>} [options.env] environment variables
 * @param {object} [options.disk] node's fs, to read files that aren't in memory from it
 * @param {(path: string, forExpander: boolean) => Promise<object | undefined>}
 *   [options.library] gets a module that isn't loaded yet, such as std/iter, for load
 * @returns {Promise<{eval: (code: string) => Promise<any>,
 *                    load: (compiled: object | function) => Promise<void>,
 *                    import: (compiled: object) => Promise<object>,
 *                    fs: object}>} eval is for plain Scheme
 */
export async function createGerbil({ library, ...options } = {}) {
  const { addModule, load: run, importValues, compileFile, reloadSource, moduleInfo,
          setFetchLibrary, RTS, eval: evaluate, ...gerbil } =
    await start('gerbil', program, createFs, options);

  // A gerbil.js made by trim.js has left out the procedures that no code it was made for
  // uses, and lists their names. Code that names one of them loads them first, from
  // gerbil-rest.js. A gerbil.js that isn't trimmed has no list, and gerbil-rest.js is empty.
  // When the build checked all its compiled code (gerbil-loader's plugin does), that code
  // isn't searched again here: searching costs time on every load. What the library gives
  // still is. Code for eval isn't searched: it is Scheme, which this can't read, and its
  // macros can expand to calls of procedures that it doesn't name. So eval loads the rest.
  const cut = RTS.trimmed && new Set(RTS.trimmed.cut);
  const checked = Boolean(RTS.trimmed?.checked);
  let rest;                             // a promise, once it is loading
  // the names in compiled JavaScript: in strings, after a dot, or by themselves. Comments
  // and regular expressions (after an operator, a bracket or return) are skipped, as a quote
  // in one would start a string.
  const NAME = new RegExp(String.raw`\/\/[^\n]*|\/\*[\s\S]*?\*\/`
    + String.raw`|(?:(?<=[(,=:[!&|?{};+\-*%<>~^]\s*)|(?<=(?<![\w$.])return\s*))`
    + String.raw`\/(?![*/])(?:\\.|\[(?:\\.|[^\]\\\n])*\]|[^/\\\n[])+\/[a-z]*`
    + String.raw`|"((?:[^"\\]|\\.)*)"|'((?:[^'\\]|\\.)*)'|\x60([^\x60\\$]*)\x60|\.([A-Za-z_$][\w$]*)`
    + String.raw`|[^\s()[\]{}"'\x60;,.=!&|?:<>~^*%+/]+`, 'g');
  const namesCut = (text) => {
    for (const m of text.matchAll(NAME)) if (cut.has(m[1] ?? m[2] ?? m[3] ?? m[4] ?? m[0])) return true;
    return false;
  };
  const loadRest = () => rest ??= import('./gerbil-rest.js')
    .then(({ default: define }) => define(RTS.trimmed.scope()))
    .catch((exn) => { rest = undefined; throw exn; });
  // before compiled code runs
  const prepare = async (...texts) => {
    if (cut && !rest && texts.some(namesCut)) await loadRest();
    else if (rest) await rest;
  };
  const sources = (compiled, seen = new Set()) => {
    if (typeof compiled === 'function') return [compiled.toString()];
    if (loaded.has(compiled) || seen.has(compiled)) return [];
    seen.add(compiled);
    return [...Object.values(compiled.modules).map((module) => module.toString()),
            ...Object.values(compiled.exports ?? {}),
            ...(compiled.imports ?? []).flatMap((other) => sources(other, seen))];
  };

  // Compiled Gerbil modules become available for import and load-module, and run on first
  // use. A function is the output of gsc and runs now.
  // A module can have imports, the other ones that it needs. Adding them doesn't wait for
  // anything, so it is done all at once: no other load sees a module half added. A module
  // only counts as loaded when it and its imports are, so a load that failed is done again.
  const loaded = new Set();
  const add = (compiled, adding) => {
    if (loaded.has(compiled) || adding.has(compiled)) return;     // in a circle of imports
    adding.add(compiled);
    for (const other of compiled.imports ?? []) add(other, adding);
    for (const [path, text] of Object.entries(compiled.files)) {
      gerbil.fs.writeFileSync(`/gerbil/lib/${path}`, text);
    }
    for (const [path, module] of Object.entries(compiled.modules)) {
      addModule(`/gerbil/lib/${path}.o1`, module);
    }
  };
  const load = async (compiled, unchecked = !checked) => {
    if (cut && unchecked) await prepare(...sources(compiled));
    else if (rest) await rest;
    if (typeof compiled === 'function') return run(compiled);
    const adding = new Set();
    add(compiled, adding);
    for (const module of adding) loaded.add(module);
  };

  // Run a compiled module and get the JavaScript versions of what it exports, by name
  const importModule = async (compiled) => {
    await load(compiled);
    const names = Object.keys(compiled.exports);
    const values = await importValues(compiled.id, Object.values(compiled.exports));
    return Object.fromEntries(names.map((name, i) => [name, values[i]]));
  };

  // The library is asked once for each module. Who asks while it is being fetched waits for
  // that, and a fetch that failed is tried again the next time.
  if (library) {
    const fetched = new Set();
    const fetching = new Map();
    await setFetchLibrary(async (path, forExpander) => {
      const key = `${path} ${forExpander}`;
      if (fetched.has(key)) return false;
      if (!fetching.has(key)) {
        const fetch = (async () => {
          const compiled = await library(path, forExpander);
          if (compiled) await load(compiled, true);
          return compiled !== undefined;
        })();
        fetching.set(key, fetch);
        fetch.then(() => fetched.add(key), () => {}).finally(() => fetching.delete(key));
      }
      return fetching.get(key);
    });
  }

  // Without gerbil-rest.js, as in a build that only runs its own code, eval still runs, and
  // fails only if the code needs what was left out.
  const evalScheme = async (code) => {
    if (cut) await loadRest().catch(() => {});
    return evaluate(code);
  };

  return { ...gerbil, eval: evalScheme, load: (compiled) => load(compiled), import: importModule,
           compiler: { compileFile, reloadSource, moduleInfo } };       // for compile.js
}

export default createGerbil;
