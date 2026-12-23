// Check a gerbil.js made by trim.mjs against the compiled code that will run on it: it
// fails, and lists them, when that code names a global that trim.mjs left out.
//
//   node trim-check.mjs <gerbil.js from trim.mjs> <file or directory> ...
//
// The code is the output of gsc as compiled modules have it, minified or not: a module
// takes the runtime's names from `RTS.names`, as `let {_g: f, _e: x, _i: l, ...} = RTS.names`,
// and names a global as `f["name"]` (a variable, or a call through _u) or `x["name"]` (a
// primitive that it calls directly; when that is missing, JavaScript throws a TypeError
// inside the trampoline, which leaves that Gerbil unusable). gerbil-loader's modules also
// name the globals that they export, which import-values looks up by name. Symbols aren't
// references, but (eval 'name) or ##global-var-ref can make them one: these are only counted.
//
// With gerbil-rest.js beside it, runtime.js loads what was left out before such code runs,
// so a name listed here costs a download, not an error; this check is for the build.
import fs from 'fs';
import path from 'path';

const STR = String.raw`"((?:[^"\\]|\\.)*)"|'((?:[^'\\]|\\.)*)'|\x60([^\x60\\$]*)\x60`;
const unquote = (m, i) => {
  const s = m[i] ?? m[i + 1] ?? m[i + 2];
  try { return m[i] !== undefined ? JSON.parse(`"${s}"`) : s; } catch { return s; }
};
const esc = (id) => id.replaceAll('$', '\\$');

/** The globals that code names, by kind: global, entry (primitive), export, symbol. */
export function referencedNames(text) {
  const found = { global: new Set(), entry: new Set(), export: new Set(), symbol: new Set() };
  const scopes = [...text.matchAll(/\{([^{}]*)\}\s*=\s*([\w$]+)\.names\b/g)];
  const segments = scopes.length
    ? scopes.map((m, i) => [m, text.slice(m.index, scopes[i + 1]?.index ?? text.length)])
    : [[null, text]];
  for (const [m, segment] of segments) {
    const alias = { _g: ['_g'], _e: ['_e'], _i: ['_i'] };
    if (m) {
      for (const part of m[1].split(',')) {
        const [key, local] = part.split(':').map((x) => x.trim());
        if (alias[key]) alias[key].push(local ?? key);
      }
    }
    for (const [key, kind] of [['_g', 'global'], ['_e', 'entry']]) {
      for (const a of new Set(alias[key])) {
        const re = new RegExp(String.raw`(?<![\w$.])${esc(a)}\s*(?:\[\s*(?:${STR})\s*\]|\.([A-Za-z_$][\w$]*))`, 'g');
        for (const r of segment.matchAll(re)) found[kind].add(r[4] ?? unquote(r, 1));
      }
    }
    for (const a of new Set(alias._i)) {
      const re = new RegExp(String.raw`(?<![\w$.])${esc(a)}\(\s*(?:${STR})\s*\)`, 'g');
      for (const r of segment.matchAll(re)) found.symbol.add(unquote(r, 1));
    }
  }
  // gerbil-loader: exports: {"name": "global", ...}
  for (const m of text.matchAll(/exports\s*:\s*\{([^{}]*)\}/g)) {
    for (const r of m[1].matchAll(new RegExp(String.raw`:\s*(?:${STR})`, 'g'))) found.export.add(unquote(r, 1));
  }
  return found;
}

/** The names that trim.mjs left out, from the gerbil.js that it made. */
export function cutNames(gerbilJs) {
  const m = gerbilJs.match(/trimmed\s*=\s*\{\s*cut\s*:\s*(\[[^\]]*\])/);
  if (!m) throw new Error('trim-check: this gerbil.js isn\'t trimmed (no RTS.trimmed)');
  return new Set(JSON.parse(m[1]));
}

const files = (roots) => roots.flatMap((root) => fs.statSync(root).isDirectory()
  ? fs.readdirSync(root, { recursive: true }).filter((f) => /\.m?js$/.test(f))
    .map((f) => path.join(root, f)).filter((f) => fs.statSync(f).isFile())
  : [root]);

if (process.argv[1] && path.resolve(process.argv[1]) === import.meta.filename) {
  const [runtime, ...roots] = process.argv.slice(2);
  if (!roots.length) {
    console.error('usage: node trim-check.mjs <trimmed gerbil.js> <file or directory> ...');
    process.exit(2);
  }
  const cut = cutNames(fs.readFileSync(runtime, 'utf8'));
  const missing = new Map();            // name -> { kinds, files }
  const symbols = new Set();
  const totals = { global: new Set(), entry: new Set(), export: new Set() };
  let checked = 0;
  for (const file of files(roots)) {
    const text = fs.readFileSync(file, 'utf8');
    if (text.includes('RTS.trimmed') || /trimmed\s*=\s*\{\s*cut/.test(text)) continue;  // the runtime
    checked++;
    const found = referencedNames(text);
    for (const kind of ['global', 'entry', 'export']) {
      for (const name of found[kind]) {
        totals[kind].add(name);
        if (!cut.has(name)) continue;
        const entry = missing.get(name) ?? { kinds: new Set(), files: new Set() };
        entry.kinds.add(kind); entry.files.add(path.relative(process.cwd(), file));
        missing.set(name, entry);
      }
    }
    for (const name of found.symbol) if (cut.has(name)) symbols.add(name);
  }
  console.log(`${checked} files: ${totals.global.size} globals, ${totals.entry.size} primitives, ` +
              `${totals.export.size} exports named; ${cut.size} procedures left out of ${runtime}`);
  if (symbols.size) {
    console.log(`${symbols.size} symbols name a procedure left out (only a problem for eval ` +
                `or ##global-var-ref): ${[...symbols].sort().slice(0, 20).join(' ')}` +
                (symbols.size > 20 ? ' ...' : ''));
  }
  if (missing.size) {
    console.log(`MISSING: ${missing.size} names that the code uses were left out:`);
    for (const [name, { kinds, files: where }] of [...missing].sort()) {
      console.log(`  ${name}  (${[...kinds].join(', ')}) in ${[...where].slice(0, 3).join(', ')}` +
                  (where.size > 3 ? ` and ${where.size - 3} more` : ''));
    }
    process.exit(1);
  }
  console.log('ok: nothing that the code names was left out');
}
