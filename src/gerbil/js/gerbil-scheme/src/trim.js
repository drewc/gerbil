// A smaller gerbil.js for given compiled code: the runtime without the procedures of Gambit's
// and Gerbil's libraries that nothing can call, and a check that nothing the code names was left
// out. gerbil-loader's plugin for vite and rollup uses this when it is given { trim: true };
// ../trim.mjs and ../trim-check.mjs do it from the command line.
//
// How it works. gsc links every procedure as a top-level statement
// `_m(label = () => {...}, nfree, name, info, prim)` followed by the `_j`, `_k` and `_l`
// statements of its control points; `_m` puts the procedure in the table of globals `_g`
// and of entry points `_e` by name. Within the runtime, code refers to a procedure by its
// label or by name, `_g["car"]`, `_e["##+"]`. Compiled modules loaded later only by name,
// through those tables, or by a symbol that `##global-var-ref` looks up (import-values,
// eval). So: the roots are every statement that isn't a procedure or a constant (the
// runtime, each module's initialization) and every name that appears in the code that will
// run on it; a procedure is kept when a kept statement names its label, or a string in it its
// name. What is left out goes to gerbil-rest.js, which runtime.js loads before code that names
// one of them runs, unless the build checked that no such code is there (`checked`).
// Code that builds a name at run time, such as (eval (string->symbol s)), can still reach
// something that is gone: it is unbound then.
//
// This needs @swc/core, and the unminified gerbil.js that the build leaves in trim/gerbil.js.
import { minify as swcMinify, parseSync } from '@swc/core';
import { minify } from './minify.js';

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
 * @param {{checked?: boolean, modules?: string[]}} [options] checked: the build checked all the
 *   compiled code that will run on it, so runtime.js needn't look for names that were left
 *   out; modules: what trimModules left out of the modules of the library, for runtime.js
 * @returns {{ code: string, kept: string[], removed: string[] }} the code, not minified,
 *   and the names of the procedures kept and left out
 */
export function trim(source, names, { checked = false, modules } = {}) {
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
  const hook = `RTS.trimmed = { cut: ${JSON.stringify([...new Set(removed)])},${checked ? ' checked: true,' : ''}\n` +
               (modules ? `modules: ${JSON.stringify(modules)},\n` : '') +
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

/** The names that trim left out, from the gerbil.js that it made. */
export function cutNames(gerbilJs) {
  // as trim wrote it, or minified again: a bundler can make the array `a,b,...`.split(",")
  // and annotate that call, as Rolldown does: cut:/* @__PURE__ */ `a,b`.split(",")
  const _ = String.raw`(?:\s|\/\*[\s\S]*?\*\/)*`;
  const m = gerbilJs.match(new RegExp(String.raw`trimmed${_}=${_}\{${_}cut${_}:${_}(?:(\[(?:\s*"(?:[^"\\]|\\.)*"\s*,?)*\s*\])|(["'\x60])((?:(?!\2)[^\\])*)\2${_}\.split\(${_}(["'\x60]),\4${_}\))`));
  if (!m) throw new Error('trim-check: this gerbil.js isn\'t trimmed (no RTS.trimmed)');
  return new Set(m[1] !== undefined ? JSON.parse(m[1]) : m[3].split(','));
}

/**
 * Trim and minify gerbil.js for the code that will run on it.
 * @param {string} source the unminified gerbil.js, trim/gerbil.js in this package
 * @param {Iterable<string>} texts all the compiled code that will run on it
 * @param {{checked?: boolean, modules?: string[]}} [options] see trim
 * @returns {Promise<{code: string, rest: string, kept: string[], removed: string[]}>} the
 *   minified code of gerbil.js and gerbil-rest.js, and the procedures kept and left out
 */
export async function trimRuntime(source, texts, options) {
  const names = new Set();
  for (const text of texts) namesIn(text, names);
  const { code, rest, kept, removed } = trim(source, names, options);
  const restMin = await swcMinify(rest, { module: true, mangle: true, compress: { sequences: false } });
  return { code: await minify(code), rest: restMin.code, kept, removed };
}

/**
 * What compiled code names of what was left out.
 * @param {Set<string>} cut the names left out, from cutNames or trim's removed
 * @param {Iterable<[string, string]>} files [name, text] of all the code that will run
 * @returns {{missing: Map<string, {kinds: Set<string>, files: Set<string>}>,
 *            symbols: Set<string>, totals: Record<string, Set<string>>, checked: number}}
 *   missing: the names that the code uses; symbols: those only quoted, which matter only to
 *   eval or ##global-var-ref
 */
export function missingNames(cut, files) {
  const missing = new Map();
  const symbols = new Set();
  const totals = { global: new Set(), entry: new Set(), export: new Set() };
  let checked = 0;
  for (const [file, text] of files) {
    if (/trimmed\s*=\s*\{\s*cut/.test(text)) continue;  // the runtime
    checked++;
    const found = referencedNames(text);
    for (const kind of ['global', 'entry', 'export']) {
      for (const name of found[kind]) {
        totals[kind].add(name);
        if (!cut.has(name)) continue;
        const entry = missing.get(name) ?? { kinds: new Set(), files: new Set() };
        entry.kinds.add(kind); entry.files.add(file);
        missing.set(name, entry);
      }
    }
    for (const name of found.symbol) if (cut.has(name)) symbols.add(name);
  }
  return { missing, symbols, totals, checked };
}

// The modules of the library in a bundle, trimmed the same way (gerbil-loader's
// { trim: { modules: true } }). A file of dist/std is `export default { imports, files,
// modules: { path: (RTS) => {...}, ... } }`, minified: each function has the statements that
// gsc wrote, `_cst = constant`, `_m(label = ...)` with its control points, and
// `_module_register(...)`, but with the variables and the names of the runtime renamed, as
// `let { _m: X, ... } = RTS.names`. The module's initialization is a procedure that
// _module_register names, and binds what the module defines; a procedure of a module that
// isn't bound there is only reached by name, through `_g`, `_e` or a symbol, as in the runtime.
// So the roots are every statement that is neither a procedure nor a constant, and the names in
// the rest of the bundle; a procedure is kept when kept code of the same module names its label,
// or kept code of any module, or the bundle, its name. What no root reaches goes to the rest of
// that module: a function of the module's variables, in std-rest.js, which runtime.js loads
// with gerbil-rest.js. A trimmed module gives runtime.js its variables when it runs
// (RTS.trimmed.module), so that its rest can run then or later.

const PURE_CALL = /^_(i|X|z|F|make_interned_\w+|bignum_\w+)$/;  // constants, as in PURE above
const PURE_NEW = /^_[A-Z]\w*$/;                                   // new _ScmString(...) and so on
const SKIP = new Set(['span', 'ctxt', 'type', 'raw']);

// the names that a pattern binds
function bindings(pat, out = []) {
  if (!pat) return out;
  switch (pat.type) {
    case 'Identifier': out.push(pat.value); break;
    case 'Parameter': bindings(pat.pat, out); break;
    case 'AssignmentPattern': bindings(pat.left, out); break;
    case 'RestElement': bindings(pat.argument, out); break;
    case 'ArrayPattern': for (const e of pat.elements) bindings(e, out); break;
    case 'ObjectPattern':
      for (const p of pat.properties) {
        if (p.type === 'KeyValuePatternProperty') bindings(p.value, out);
        else if (p.type === 'AssignmentPatternProperty') out.push(p.key.value);
        else bindings(p, out);
      }
      break;
  }
  return out;
}

// What code refers to: the identifiers that aren't parameters of a function in it, the
// strings, and the identifiers that it assigns. Too many is safe: an identifier that a block
// inside declares counts as a reference to the variable of the module with that name.
function refs(node, bound, found) {
  if (Array.isArray(node)) {
    for (const x of node) refs(x, bound, found);
    return found;
  }
  if (!node || typeof node !== 'object') return found;
  const rest = (...skip) => {
    for (const key in node) if (!SKIP.has(key) && !skip.includes(key)) refs(node[key], bound, found);
  };
  switch (node.type) {
    case 'Identifier':
      if (!bound.has(node.value)) found.ids.add(node.value);
      break;
    case 'StringLiteral':
      found.strings.add(node.value);
      break;
    case 'MemberExpression': case 'SuperPropExpression':
      refs(node.object, bound, found);
      if (node.property.type === 'Computed') refs(node.property.expression, bound, found);
      break;
    case 'KeyValueProperty': case 'KeyValuePatternProperty': case 'GetterProperty': case 'SetterProperty':
    case 'MethodProperty': case 'ClassMethod': case 'ClassProperty':
      if (node.key?.type === 'Computed') refs(node.key.expression, bound, found);
      if (/Method|Getter|Setter/.test(node.type)) {
        const inner = new Set(bound);
        for (const p of node.params ?? node.function?.params ?? []) bindings(p, []).forEach((n) => inner.add(n));
        if (node.param) bindings(node.param).forEach((n) => inner.add(n));
        for (const key in node) if (!SKIP.has(key) && key !== 'key') refs(node[key], inner, found);
      } else rest('key');
      break;
    case 'ArrowFunctionExpression': case 'FunctionExpression': case 'FunctionDeclaration': {
      const inner = new Set(bound);
      for (const p of node.params) bindings(p).forEach((n) => inner.add(n));
      if (node.type === 'FunctionExpression' && node.identifier) inner.add(node.identifier.value);
      if (node.type === 'FunctionDeclaration') found.ids.add(node.identifier.value);
      refs(node.params, inner, found);
      refs(node.body, inner, found);
      break;
    }
    case 'CatchClause': {
      const inner = new Set(bound);
      bindings(node.param).forEach((n) => inner.add(n));
      refs(node.body, inner, found);
      break;
    }
    case 'AssignmentExpression':
      for (const n of bindings(node.left)) if (!bound.has(n)) found.assigned.add(n);
      rest();
      break;
    case 'UpdateExpression':
      if (node.argument.type === 'Identifier' && !bound.has(node.argument.value)) {
        found.assigned.add(node.argument.value);
      }
      rest();
      break;
    default:
      rest();
  }
  return found;
}
const refsOf = (node) => refs(node, new Set(), { ids: new Set(), strings: new Set(), assigned: new Set() });

const parseModule = (source) => parseSync(source, { syntax: 'ecmascript', target: 'es2022', isModule: true });

/**
 * Where the functions of the modules are in a file of gerbil-scheme's dist/std.
 * @param {string} source the file
 * @returns {{path: string, start: number, end: number, outer: Set<string>}[] | null} null:
 *   not as expected; outer: the names that the file declares, around the functions
 */
export function moduleFunctions(source) {
  if (/[^\x00-\x7f]/.test(source)) return null;
  const ast = parseModule(source);
  const base = ast.span.start;
  const outer = new Set();
  for (const s of ast.body) {
    if (s.type === 'ImportDeclaration') for (const x of s.specifiers) outer.add(x.local.value);
    else if (s.type === 'VariableDeclaration') for (const d of s.declarations) bindings(d.id, []).forEach((n) => outer.add(n));
    else if (s.identifier) outer.add(s.identifier.value);
    else if (s.type !== 'ExportDefaultExpression') return null;
  }
  const last = ast.body.at(-1);
  if (last?.type !== 'ExportDefaultExpression' || last.expression.type !== 'ObjectExpression') return null;
  const modules = last.expression.properties.find((p) => p.type === 'KeyValueProperty' &&
    (p.key.value ?? p.key.raw) === 'modules');
  if (modules?.value.type !== 'ObjectExpression') return null;
  return modules.value.properties.flatMap((p) => p.type === 'KeyValueProperty' &&
    p.key.type === 'StringLiteral' && p.value.type === 'ArrowFunctionExpression'
    ? [{ path: p.key.value, start: p.value.span.start - base, end: p.value.span.end - base, outer }] : []);
}

// one module function: its statements as nodes, as trim does for the runtime
function moduleNodes({ path, text, outer = new Set() }) {
  const prefix = 'export default ';
  const ast = parseModule(prefix + text);
  const base = ast.span.start + prefix.length;
  const fn = ast.body[0]?.expression;
  const whole = () => {
    const found = refsOf(fn ?? ast);
    return { path, text, whole: true, nodes: [{ root: true, found, stmts: [] }] };
  };
  if (fn?.type !== 'ArrowFunctionExpression' || fn.params.length !== 1 ||
      fn.params[0].type !== 'Identifier' || !fn.body.stmts ||
      fn.body.stmts.length === 0) return whole();
  const param = fn.params[0].value;
  const stmts = fn.body.stmts;
  const at = (n) => text.slice(n.span.start - base, n.span.end - base);

  const declared = new Set([param]);    // the variables of the function
  const runtime = new Map();            // local name -> name in RTS.names
  for (const s of stmts) {
    if (s.type !== 'VariableDeclaration') continue;
    for (const d of s.declarations) {
      bindings(d.id).forEach((n) => declared.add(n));
      // const list = (...items) => items.reduceRight(...), from module.js: a constant list
      if (d.id.type === 'Identifier' && d.init?.type === 'ArrowFunctionExpression' &&
          d.init.params.length === 1 && d.init.params[0].type === 'RestElement' &&
          /^\(\.\.\.(\w+)\)\s*=>\s*\1\.reduceRight\(/.test(at(d.init))) runtime.set(d.id.value, '_X');
      if (d.id.type === 'ObjectPattern' && d.init?.type === 'MemberExpression' &&
          d.init.object.type === 'Identifier' && d.init.object.value === param &&
          d.init.property.value === 'names') {
        for (const p of d.id.properties) {
          if (p.type === 'KeyValuePatternProperty' && p.value.type === 'Identifier') runtime.set(p.value.value, p.key.value);
          else if (p.type === 'AssignmentPatternProperty') runtime.set(p.key.value, p.key.value);
        }
      }
    }
  }
  if (runtime.size === 0) return whole();
  const nameOf = (e) => e?.type === 'Identifier' ? runtime.get(e.value) : undefined;
  const pure = (e) => {
    if (!e) return true;
    switch (e.type) {
      case 'StringLiteral': case 'NumericLiteral': case 'BooleanLiteral': case 'NullLiteral':
      case 'BigIntLiteral': case 'Identifier':
        return true;
      case 'UnaryExpression': return e.operator !== 'delete' && pure(e.argument);
      case 'ArrayExpression': return e.elements.every((x) => !x || (!x.spread && pure(x.expression)));
      case 'CallExpression':
        return PURE_CALL.test(nameOf(e.callee) ?? '') && e.arguments.every((a) => !a.spread && pure(a.expression));
      case 'NewExpression':
        return PURE_NEW.test(nameOf(e.callee) ?? '') && (e.arguments ?? []).every((a) => !a.spread && pure(a.expression));
      default: return false;
    }
  };

  const nodes = [];
  const defOf = new Map();
  const symOf = new Map();
  let current = null;                   // the procedure that control points belong to
  let unexpected = false;
  const define = (id, node) => {
    if (!defOf.has(id)) defOf.set(id, []);
    defOf.get(id).push(node);
    (node.defs ??= []).push(id);
  };
  const vars = [];                      // var a, b, ...: they stay
  stmts.forEach((s, i) => {
    if (s.type === 'VariableDeclaration' && s.kind === 'var' && s.declarations.every((d) => !d.init)) {
      vars.push(i);
      return;
    }
    const e = s.type === 'ExpressionStatement' ? s.expression : null;
    const first = e?.type === 'CallExpression' ? e.arguments[0]?.expression : null;
    if (first?.type === 'AssignmentExpression' && first.operator === '=' &&
        first.left.type === 'Identifier' && declared.has(first.left.value)) {
      const kind = nameOf(e.callee);
      const label = first.left.value;
      if (kind === '_m') {
        const arg = e.arguments[2]?.expression;
        const name = arg?.type === 'Identifier' ? symOf.get(arg.value)
          : arg?.type === 'CallExpression' && nameOf(arg.callee) === '_i' &&
            arg.arguments[0]?.expression.type === 'StringLiteral' ? arg.arguments[0].expression.value
            : undefined;
        if (name !== undefined) {
          current = { stmts: [i], root: false, name };
          nodes.push(current);
          define(label, current);
          return;
        }
      } else if (['_j', '_k', '_l'].includes(kind) && current) {
        current.stmts.push(i);
        define(label, current);
        return;
      }
    }
    // a procedure or a control point that isn't as expected: what belongs to what is unclear
    if (['_m', '_j', '_k', '_l'].includes(nameOf(e?.callee))) unexpected = true;
    if (e?.type === 'AssignmentExpression' && e.operator === '=' && e.left.type === 'Identifier' &&
        declared.has(e.left.value) && e.left.value !== param && pure(e.right)) {
      const r = e.right;
      if (r.type === 'CallExpression' && nameOf(r.callee) === '_i' &&
          r.arguments[0]?.expression.type === 'StringLiteral') {
        symOf.set(e.left.value, r.arguments[0].expression.value);
      }
      const node = { stmts: [i], root: false };
      nodes.push(node);
      define(e.left.value, node);
      return;
    }
    nodes.push({ stmts: [i], root: true });
  });
  if (unexpected) return whole();
  for (const node of nodes) {
    node.found = refsOf(node.stmts.map((i) => stmts[i]));
    // a name of the file around the function can't be passed to the rest: keep it
    if (!node.root && [...node.found.ids].some((id) => !declared.has(id) && outer.has(id))) node.root = true;
  }
  return {
    path, text, param, declared, nodes, defOf, vars: vars.map((i) => stmts[i]),
    header: text.slice(0, stmts[0].span.start - base),
    footer: text.slice(stmts.at(-1).span.end - base),
    stmtText: (i) => at(stmts[i])
  };
}

/**
 * Trim the modules of the library in a bundle to what the rest of the bundle reaches.
 * @param {{path: string, text: string, outer?: Set<string>}[]} functions the functions of the
 *   modules, as moduleFunctions finds them; outer: the names that their file declares
 * @param {Iterable<string>} texts the rest of the code of the bundle
 * @returns {{code: Map<string, string>, rest: string, removed: string[], kept: string[]}}
 *   code: the trimmed function by path; rest: the source of an object with the function of
 *   each module's rest by path; and the names of the procedures left out and kept
 */
export function trimModules(functions, texts) {
  const modules = functions.map(moduleNodes);
  const procOf = new Map();
  for (const module of modules) {
    for (const node of module.nodes) {
      node.module = module;
      if (node.name === undefined) continue;
      if (!procOf.has(node.name)) procOf.set(node.name, []);
      procOf.get(node.name).push(node);
    }
  }
  const reached = new Set();
  const queue = [];
  const reach = (node) => { if (!reached.has(node)) { reached.add(node); queue.push(node); } };
  const reachName = (name) => { for (const node of procOf.get(name) ?? []) reach(node); };
  const close = () => {
    while (queue.length) {
      const node = queue.pop();
      for (const id of node.found.ids) for (const other of node.module.defOf?.get(id) ?? []) reach(other);
      for (const s of node.found.strings) reachName(s);
    }
  };
  for (const module of modules) for (const node of module.nodes) if (node.root) reach(node);
  const names = new Set();
  for (const text of texts) namesIn(text, names);
  for (const name of names) reachName(name);
  close();

  // as in trim: a rest can't assign to a variable that it gets from its module. Keeping such a
  // statement can reach more, also in other modules, so this goes on until none is left.
  const split = (module) => {
    const restNodes = module.nodes.filter((node) => !reached.has(node));
    const restDefs = new Set(restNodes.flatMap((node) => node.defs ?? []));
    const imports = new Set();
    for (const node of restNodes) {
      for (const id of node.found.ids) if (module.declared.has(id) && !restDefs.has(id)) imports.add(id);
    }
    return { restNodes, restDefs, imports };
  };
  for (let again = true; again;) {
    again = false;
    for (const module of modules) {
      if (module.whole) continue;
      const { restNodes, imports } = split(module);
      for (const node of restNodes) {
        if ([...node.found.assigned].some((id) => imports.has(id))) { reach(node); again = true; }
      }
    }
    close();
  }

  const code = new Map();
  const rests = [];
  for (const module of modules) {
    const { restNodes, restDefs, imports } = module.whole ? { restNodes: [] } : split(module);
    if (restNodes.length === 0) {
      code.set(module.path, module.text);
      continue;
    }
    const keptNodes = module.nodes.filter((node) => reached.has(node));
    const kept = keptNodes.flatMap((node) => node.stmts).sort((a, b) => a - b);
    // the variables that are still used, as in trim
    const used = new Set([...imports, ...keptNodes.flatMap((node) => [...node.found.ids, ...node.defs ?? []])]);
    const vars = module.vars.flatMap((s) => s.declarations.map((d) => d.id.value)).filter((n) => used.has(n));
    const scope = [...imports].sort().join(',');
    code.set(module.path, module.header + (vars.length ? `var ${vars.join(',')};\n` : '') +
             kept.map(module.stmtText).join('\n') +
             `\n${module.param}.trimmed.module(${JSON.stringify(module.path)},()=>({${scope}}));` +
             module.footer);
    const restStmts = restNodes.flatMap((node) => node.stmts).sort((a, b) => a - b);
    rests.push(`${JSON.stringify(module.path)}:({${scope}})=>{\n` +
               `${restDefs.size ? `var ${[...restDefs].join(',')};\n` : ''}` +
               `${restStmts.map(module.stmtText).join('\n')}\n}`);
  }
  const procs = modules.flatMap((module) => module.nodes.filter((node) => node.name !== undefined));
  return {
    code,
    rest: `{\n${rests.join(',\n')}\n}`,
    removed: [...new Set(procs.filter((node) => !reached.has(node)).map((node) => node.name))],
    kept: [...new Set(procs.filter((node) => reached.has(node)).map((node) => node.name))]
  };
}
