// A smaller gerbil.js for one program: the runtime without the procedures of Gambit's and
// Gerbil's libraries that nothing can call. Opt in; dist/gerbil.js stays whole.
//
//   node trim.mjs <build-dir>/gerbil-scheme/gerbil.js <out-dir> <root> ...
//
// The input is what ../build.sh leaves in $BUILD_DIR, before build.mjs minifies it; the
// output is minified, a drop-in for dist/gerbil.js. A root is a file or a directory of
// .js and .mjs files: all the compiled code that will run on this runtime, such as a
// program's bundle and the modules of :std that it uses. This package's own src and that
// of gambit-scheme are always roots.
//
// How it works. gsc links every procedure as a top-level statement
// `_m(label = () => {...}, nfree, name, info, prim)` followed by the `_j`, `_k` and `_l`
// statements of its control points; `_m` puts the procedure in the table of globals `_g`
// and of entry points `_e` by name. Within the runtime, code refers to a procedure by its
// label or by name, `_g["car"]`, `_e["##+"]`. Compiled modules loaded later only by name,
// through those tables, or by a symbol that `##global-var-ref` looks up (import-values,
// eval). So: the roots are every statement that isn't a procedure or a constant (the
// runtime, each module's initialization) and every name that appears in a root file;
// a procedure is kept when a kept statement names its label, or a string in it its name.
// What is left out is unbound: calling it raises "Unbound variable", it doesn't
// misbehave. Code that builds a name at run time, such as (eval (string->symbol s)), can
// still reach something that is gone; Scheme evaluated from strings counts only if the
// string is in a root file.
import fs from 'fs';
import path from 'path';
import { minify as swcMinify, parseSync } from '@swc/core';
import { minify } from '../gambit/gambit-scheme/minify.mjs';

const IDENT = /(?<![\w$.])_[A-Za-z0-9_$]+/g;
const STRING = /"((?:[^"\\\n]|\\.)*)"|'((?:[^'\\\n]|\\.)*)'/g;
// a constant or a definition, which can go when nothing refers to it
const PURE = /^(_i|_X|_z|_F|_make_interned_\w+|_bignum_\w+)\(|^new _\w+\(|^[[\d"'!-]|^null\b|^\(?[\w$, ]*\)? =>|^function\b|^\{\}|^void 0/;

/** The names in compiled code that may refer to a global: strings, identifiers, symbols. */
export function namesIn(text, names = new Set()) {
  for (const m of text.matchAll(STRING)) {
    const s = m[1] ?? m[2];
    names.add(s);
    try { names.add(JSON.parse(`"${s}"`)); } catch { /* not JSON's escapes */ }
  }
  for (const m of text.matchAll(/[A-Za-z_$][\w$]*/g)) names.add(m[0]);
  for (const m of text.matchAll(/[^\s()[\]{}"'`;,]+/g)) names.add(m[0]);
  return names;
}

/**
 * @param {string} source gerbil.js as build.sh makes it, not minified
 * @param {Set<string>} names what the roots name, from namesIn
 * @returns {{ code: string, kept: string[], removed: string[] }} the code, not minified,
 *   and the names of the procedures kept and left out
 */
export function trim(source, names) {
  if (/[^\x00-\x7f]/.test(source)) throw new Error('trim: expected ASCII, as gsc writes it');
  const ast = parseSync(source, { syntax: 'ecmascript', target: 'es2022', isModule: true });
  const base = ast.span.start;
  const fn = ast.body[0]?.decl;
  if (ast.body.length !== 1 || fn?.type !== 'FunctionExpression') {
    throw new Error('trim: expected export default function (...) {...}');
  }
  const stmts = fn.body.stmts;
  const text = (n) => source.slice(n.span.start - base, n.span.end - base);

  const nodes = [];                     // { stmts, root, name? }
  const defOf = new Map();              // identifier -> nodes that define it
  const procOf = new Map();             // scheme name -> procedure nodes
  const symOf = new Map();              // identifier -> the name of its symbol
  let current = null;                   // the procedure that control points belong to
  let varStmt = -1;                     // var a, b, ...: the names that hide_names declares
  const define = (id, node) => {
    if (!defOf.has(id)) defOf.set(id, []);
    defOf.get(id).push(node);
    (node.defs ??= []).push(id);
  };

  stmts.forEach((s, i) => {
    if (varStmt < 0 && s.type === 'VariableDeclaration' && s.kind === 'var' &&
        s.declarations.every((d) => !d.init)) {
      varStmt = i;
      return;
    }
    const e = s.type === 'ExpressionStatement' ? s.expression : null;
    if (e?.type === 'CallExpression' && e.callee.type === 'Identifier' &&
        e.arguments[0]?.expression.type === 'AssignmentExpression' &&
        e.arguments[0].expression.left.type === 'Identifier') {
      const label = e.arguments[0].expression.left.value;
      if (e.callee.value === '_m') {
        const arg = e.arguments[2].expression;
        const name = arg.type === 'Identifier' ? symOf.get(arg.value)
          : arg.type === 'CallExpression' ? arg.arguments[0].expression.value : undefined;
        if (name === undefined) throw new Error(`trim: no name for ${label}`);
        current = { stmts: [i], root: false, name };
        nodes.push(current);
        define(label, current);
        if (!procOf.has(name)) procOf.set(name, []);
        procOf.get(name).push(current);
        return;
      }
      if (['_j', '_k', '_l'].includes(e.callee.value) && current) {
        current.stmts.push(i);
        define(label, current);
        return;
      }
    }
    if (e?.type === 'AssignmentExpression' && e.left.type === 'Identifier') {
      const rhs = text(e.right);
      const symbol = rhs.match(/^_i\("((?:[^"\\]|\\.)*)"\)$/);
      if (symbol) symOf.set(e.left.value, JSON.parse(`"${symbol[1]}"`));
      if (PURE.test(rhs)) {
        const node = { stmts: [i], root: false };
        nodes.push(node);
        define(e.left.value, node);
        return;
      }
    }
    nodes.push({ stmts: [i], root: true });
  });

  const reached = new Set();
  const queue = [];
  const reach = (node) => { if (!reached.has(node)) { reached.add(node); queue.push(node); } };
  const reachName = (name) => { for (const node of procOf.get(name) ?? []) reach(node); };
  const nodeText = (node) => node.stmts.map((i) => text(stmts[i])).join('\n');
  const close = () => {
    while (queue.length) {
      const t = nodeText(queue.pop());
      for (const id of new Set(t.match(IDENT))) {
        for (const other of defOf.get(id) ?? []) reach(other);
      }
      for (const m of t.matchAll(STRING)) reachName(m[1] ?? m[2]);
    }
  };
  for (const node of nodes) if (node.root) reach(node);
  for (const name of names) reachName(name);
  close();

  // The rest, what is left out, becomes a function of its own that takes the variables of
  // the main file that it uses: their values when it runs. So no statement of the rest may
  // assign to one of those; such a statement stays in the main file.
  const params = new Set(fn.params.map((p) => p.pat.value));
  const declared = varStmt >= 0 ? stmts[varStmt].declarations.map((d) => d.id.value) : [];
  const inMain = new Set([...declared, ...params, 'RTS']);
  const ANY_IDENT = /(?<![\w$.])[A-Za-z_$][\w$]*/g;
  let restNodes, imports;
  for (;;) {
    restNodes = nodes.filter((node) => !reached.has(node));
    const restDefs = new Set(restNodes.flatMap((node) => node.defs ?? []));
    imports = new Set();
    for (const node of restNodes) {
      for (const id of nodeText(node).match(ANY_IDENT) ?? []) {
        if (inMain.has(id) && !restDefs.has(id)) imports.add(id);
      }
    }
    const assigns = (t, id) => new RegExp(
      `(?<![\\w$.])${id.replaceAll('$', '\\$')}\\s*(?:[-+*/%&|^]|<<|>>>?|\\*\\*)?=(?![=>])|(?:\\+\\+|--)${id.replaceAll('$', '\\$')}(?![\\w$.[])|(?<![\\w$.])${id.replaceAll('$', '\\$')}(?:\\+\\+|--)`).test(t);
    const bad = restNodes.filter((node) => {
      const t = nodeText(node);
      return [...imports].some((id) => t.includes(id) && assigns(t, id));
    });
    if (bad.length === 0) break;
    for (const node of bad) reach(node);
    close();
  }

  const keep = new Set();
  for (const node of reached) for (const i of node.stmts) keep.add(i);
  const procs = nodes.filter((node) => node.name !== undefined);
  const removed = procs.filter((node) => !reached.has(node)).map((node) => node.name);
  const rtsStmt = stmts.findIndex((s) => s.type === 'VariableDeclaration' &&
                                         s.declarations[0]?.id.value === 'RTS');
  if (rtsStmt < 0) throw new Error('trim: no RTS');
  const scope = [...imports].sort();
  const hook = `RTS.trimmed = { cut: ${JSON.stringify([...new Set(removed)])},\n` +
               `scope: () => ({ ${scope.join(', ')} }) };`;
  const body = stmts.flatMap((s, i) => i === varStmt || !keep.has(i) ? []
    : i === rtsStmt ? [text(s), hook] : [text(s)]).join('\n\n');
  let vars = '';
  if (varStmt >= 0) {
    const used = new Set(body.match(ANY_IDENT));
    vars = `var ${declared.filter((n) => used.has(n) && !params.has(n)).join(',\n')};\n`;
  }
  const restBody = stmts.filter((s, i) => i !== varStmt && !keep.has(i)).map(text).join('\n\n');
  const restVars = [...new Set(restNodes.flatMap((node) => node.defs ?? []))];
  const rest = `// What trim.mjs left out of gerbil.js, which loads it when a module needs it
export default function ({ ${scope.join(', ')} }) {
${restVars.length ? `var ${restVars.join(',\n')};\n` : ''}${restBody}
}
`;
  return {
    code: `${source.slice(0, stmts[0].span.start - base)}${vars}${body}\n}\n`,
    rest,
    kept: procs.filter((node) => reached.has(node)).map((node) => node.name),
    removed
  };
}

// the .js and .mjs files of roots, which are files or directories
function rootFiles(roots) {
  return roots.flatMap((root) => fs.statSync(root).isDirectory()
    ? fs.readdirSync(root, { recursive: true }).filter((f) => /\.m?js$/.test(f))
      .map((f) => path.join(root, f)).filter((f) => fs.statSync(f).isFile())
    : [root]);
}

const here = import.meta.dirname;
export const ownRoots = [path.join(here, 'src'), path.join(here, '../gambit/gambit-scheme/src')];

/**
 * Trim and minify: the code for dist/gerbil.js and dist/gerbil-rest.js, and the names of
 * the procedures kept and left out.
 */
export async function trimFile(input, roots) {
  const names = new Set();
  for (const file of rootFiles([...ownRoots, ...roots])) namesIn(fs.readFileSync(file, 'utf8'), names);
  const { code, rest, kept, removed } = trim(fs.readFileSync(input, 'utf8'), names);
  const restMin = await swcMinify(rest, { module: true, mangle: true, compress: { sequences: false } });
  return { code: await minify(code), rest: restMin.code, kept, removed };
}

if (process.argv[1] && path.resolve(process.argv[1]) === import.meta.filename) {
  const [input, output, ...roots] = process.argv.slice(2);
  if (!output) {
    console.error('usage: node trim.mjs <build-dir>/gerbil-scheme/gerbil.js <out-dir> <root> ...');
    process.exit(2);
  }
  const { code, rest, kept, removed } = await trimFile(input, roots);
  fs.mkdirSync(output, { recursive: true });
  fs.writeFileSync(path.join(output, 'gerbil.js'), code);
  fs.writeFileSync(path.join(output, 'gerbil-rest.js'), rest);
  console.log(`${output}: gerbil.js ${code.length} bytes, gerbil-rest.js ${rest.length}; ` +
              `${kept.length} procedures kept, ${removed.length} left out`);
  if (process.env.TRIM_REMOVED) fs.writeFileSync(process.env.TRIM_REMOVED, removed.join('\n') + '\n');
}
