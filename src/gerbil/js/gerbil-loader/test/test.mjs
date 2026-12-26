// Compile files and import the results, as a bundler does
import fs from 'fs';
import path from 'path';
import { execFile } from 'child_process';
import { promisify } from 'util';
import { fileURLToPath } from 'url';
import loader from 'gerbil-loader';
import plugin from 'gerbil-loader/vite';

// in this directory, so that the results find gerbil-scheme
const tmp = fs.mkdtempSync(path.join(import.meta.dirname, 'tmp-'));
process.on('exit', () => fs.rmSync(tmp, { recursive: true }));
const write = (name, text) => {
  fs.mkdirSync(path.dirname(path.join(tmp, name)), { recursive: true });
  fs.writeFileSync(path.join(tmp, name), text);
};
let failures = 0;

async function test(name, expected, run) {
  let result;
  try { result = await run(); } catch (exn) { result = exn.message; }
  const ok = expected instanceof RegExp ? expected.test(result)
    : JSON.stringify(result) === JSON.stringify(expected);
  if (!ok) failures++;
  console.log(ok ? 'ok  ' : 'FAIL', name, ok ? '' : result);
}

const webpack = (name, options = {}) => new Promise((resolve, reject) => {
  const dependencies = [];
  loader.call({
    async: () => (error, code) => (error ? reject(error) : resolve({ code, dependencies })),
    addDependency: (file) => dependencies.push(path.relative(tmp, file)),
    resourcePath: path.join(tmp, name),
    getOptions: () => options
  }, '');
});

// compile a file and what it imports to .mjs files, and import it
async function build(name, options) {
  const { code } = await webpack(name, options);
  const relative = [...code.matchAll(/^import "(.*)\.ss";$/gm)].map((match) => match[1]);
  for (const other of relative) await build(path.join(path.dirname(name), `${other}.ss`), options);
  fs.writeFileSync(path.join(tmp, `${name}.mjs`),
                   code.replace(/^import "(.*\.ss)";$/gm, 'import "$1.mjs";'));
  return import(path.join(tmp, `${name}.mjs`));
}

write('basic.ss', `
(export fib greeting (rename: add-one add1) shout! string->words make-adder each
        (struct-out point) my-or x-y x->y table)
(def (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))
(def greeting "hello")
(def (add-one x) (+ x 1))
(def (shout! s) (string-append (string-upcase s) "!"))
(def (string->words s) (string-split s #\\space))
(def (make-adder n) (lambda (x) (+ x n)))
(def (each f xs) (map f (vector->list xs)))
(defstruct point (x y))
(defrules my-or () ((_ a b) (let (t a) (if t t b))))
(def x-y 1)
(def x->y 2)
(def table (make-hash-table))
`);
const basic = await build('basic.ss').catch((exn) => { console.log(exn); process.exit(1); });

write('library.ss', `
(import :std/encoding/json :std/iter)
(export to-json)
(def (to-json n) (call-with-output-string
                   (cut write-json <> (for/collect (x (in-range n)) (* x x)))))
`);
await test('library', '[0,1,4]', async () => (await build('library.ss')).toJson(3));

await test('names', ['add1', 'each', 'fib', 'greeting', 'isPoint', 'make-adder', 'make-point',
                     'makeAdder', 'makePoint', 'point-x', 'point-x-set!', 'point-y',
                     'point-y-set!', 'point::t', 'point?', 'pointT', 'pointX', 'pointXSet',
                     'pointY', 'pointYSet', 'shout', 'shout!', 'string->words', 'stringToWords',
                     'table', 'x->y', 'x-y', 'xToY', 'xY'],
           () => Object.keys(basic).sort());
await test('function', 6765, () => basic.fib(20));
await test('value', 'hello', () => basic.greeting);
await test('renamed', 2, () => basic.add1(1));
await test('camel case', 'HI!', () => basic.shout('hi'));
await test('both names', true, () => basic.shout === basic['shout!']);
await test('list', ['a', 'b'], () => basic.stringToWords('a b'));
await test('function that returns one', 6, async () => (await basic.makeAdder(5))(1));
await test('callback', [2, 4], () => basic.each((x) => x * 2, [1, 2]));
await test('a Gerbil function as callback', [5, 8], () => basic.each(basic.fib, [5, 6]));
await test('struct', [7, true, false], async () => {
  const point = await basic.makePoint(7, 8);
  return [await basic.pointX(point), await basic.isPoint(point), await basic.isPoint(1)];
});
await test('error', /PAIR|NUMBER|Argument/, () => basic.add1('x'));

// a package, with modules that import each other in both ways, and macros
write('app/gerbil.pkg', '(package: my/app)\n');
write('app/main.ss', `
(import "util/macros" :my/app/state)
(export run next! macro-state)
(def (run x) (twice (next!)) (list x (next!)))
(def macro-state (from-macro))
`);
write('app/state.ss', '(export next!) (def n 0) (def (next!) (set! n (+ n 1)) n)');
write('app/util/macros.ss', `
(export twice from-macro)
(defrules twice () ((_ e) (begin e e)))
(defrules from-macro () ((_) (helper 1)))
(def (helper x) (+ x 100))
`);
const app = await build('app/main.ss').catch((exn) => { console.log(exn); process.exit(1); });
await test('package', [['a', 3], 4, 101], async () =>
  [await app.run('a'), await app.next(), app.macroState]);
await test('shared state', 5, async () => (await build('app/state.ss')).next());
await test('dependencies', ['app/state.ss', 'app/util/macros.ss'], async () =>
  (await webpack('app/main.ss')).dependencies.sort());

// changes
write('app/util/macros.ss', `
(export twice from-macro)
(defrules twice () ((_ e) e))
(defrules from-macro () ((_) 'changed))
`);
await test('a changed macro', true, async () =>
  (await webpack('app/main.ss')).code.includes('"changed"'));
write('app/util/macros.ss', '(export twice');
await test('a broken import', /macros\.ss/, () => webpack('app/main.ss'));
write('app/util/macros.ss', `
(export twice from-macro)
(defrules twice () ((_ e) e))
(defrules from-macro () ((_) 'repaired))
`);
await test('a repaired import', true, async () =>
  (await webpack('app/main.ss')).code.includes('"repaired"'));
write('bad.ss', '(export f) (def (f) (if))');
await test('compile error', /bad\.ss/, () => webpack('bad.ss'));

// packages that aren't built, from their directories
delete process.env.GERBIL_LOADPATH;
write('vendor/one/gerbil.pkg', '(package: vendor/one)\n');
write('vendor/one/sq.ss', '(export sq) (def (sq x) (* x x))');
write('vendor/two/gerbil.pkg', '(package: vendor/two)\n');
write('vendor/two/cube.ss', '(import :vendor/one/sq) (export cube) (def (cube x) (* x (sq x)))');
write('uses-one.ss', '(import :vendor/one/sq) (export f) (def (f x) (sq x))');
write('uses-two.ss', '(import :vendor/two/cube) (export g) (def (g x) (cube x))');
await test('a package not on the load path', /cannot find library module/, () => webpack('uses-one.ss'));
await test('load path', 9, async () =>
  (await build('uses-one.ss', { loadPath: [path.join(tmp, 'vendor/one')] })).f(3));
process.env.GERBIL_LOADPATH = path.join(tmp, 'vendor/two');
await test('GERBIL_LOADPATH', 8, async () => (await build('uses-two.ss')).g(2));
delete process.env.GERBIL_LOADPATH;

// the JavaScript in Gerbil code is compiled in, for pages with a policy that forbids eval; the
// pair of repeated characters and the others are encoded in different ways in the output of gsc
write('host.ss', `
(import :std/js)
(export run)
(def environment (js "[typeof exports, typeof gerbil, typeof std0, typeof _0, typeof $gerbil]"))
(def literal '#&"/*host-function*/(x) => x")
(def text "(x) => x")                   ; a string stays one
(def (run x)
  (js! "globalThis.queue = @1@; if (!globalThis.queued) { globalThis.queued = true; }" x)
  (list (js "@1@ * 2" x) (js "'é€😀aaaaaaaa' + @1@" x) (js "(await Promise.resolve(@1@)) + 1" x)
        (js-get (js-object prototype: x) "prototype") (js-call (js-global 'Math) "max" 1 x)
        (js-apply (js-global 'String) x) (js-get (js-new "Array" x) "length") \\(\\x + 1) text
        (js "typeof list") environment (unbox literal)))
`);
await test('without eval', [42, 'é€😀aaaaaaaa21', 22, 21, 21, '21', 21, 22, '(x) => x', 'undefined',
                            Array(5).fill('undefined'), '/*host-function*/(x) => x'], async () => {
  await build('host.ss');
  const { stdout } = await promisify(execFile)(process.execPath, [
    '--disallow-code-generation-from-strings', '--input-type=module', '-e',
    `const { run } = await import(${JSON.stringify(path.join(tmp, 'host.ss.mjs'))});
     console.log(JSON.stringify(await run(21))); process.exit();`]);
  return JSON.parse(stdout);
});

const watched = [];
const context = { addWatchFile: (file) => watched.push(path.relative(tmp, file)) };
await test('vite', true, async () =>
  (await plugin().transform.call(context, '', `${tmp}/app/main.ss?v=1`)).code
    .includes('"macroState"'));
await test('vite, files to watch', ['app/state.ss', 'app/util/macros.ss'], () => watched.sort());
await test('vite, another file', null, () => plugin().transform.call(context, '', '/a.js'));

// a build with trim: a smaller gerbil.js, which runs what the bundle has without gerbil-rest.js
const { rolldown } = await import('rolldown');
write('trim/main.mjs', `import { fib, makeAdder } from '../basic.ss';
console.log(JSON.stringify([await fib(10), await (await makeAdder(2))(3)]));`);
const bundle = async (options, input = 'main', name = `${input}-${options.trim}`) => {
  const build = await rolldown({ input: path.join(tmp, `trim/${input}.mjs`), plugins: [plugin(options)],
                                 logLevel: 'silent' });
  const dir = path.join(tmp, `trim/out-${name}`);
  const { output } = await build.write({ dir, format: 'es', minify: true });
  return { dir, output };
};
const whole = await bundle({ trim: false });
const trimmed = await bundle({ trim: true });
const main = ({ output }) => output.find((c) => c.fileName === 'main.js').code;
await test('trim, the bundle is smaller', true, () => main(trimmed).length < main(whole).length - 2e6);
await test('trim, checked by the build', [false, true], () =>
  [whole, trimmed].map((b) => /trimmed=\{cut:.*checked:!0/s.test(main(b))));
await test('trim, what was left out', true, () =>
  trimmed.output.some((c) => /^gerbil-rest-.*\.js$/.test(c.fileName) && c.code.length > 1e6));
await test('trim, it runs', '[55,5]', async () => {
  const { stdout } = await promisify(execFile)(process.execPath, [path.join(trimmed.dir, 'main.js')]);
  return stdout.trim();
});
await test('trim, not in a dev server', null, async () => {
  const p = plugin({ trim: true });
  p.configResolved({ command: 'serve' });
  await p.buildStart();
  return p.load.handler(fileURLToPath(import.meta.resolve('gerbil-scheme/runtime')).replace(/runtime\.js$/, 'gerbil.js'));
});

// trim: { modules: true }: the modules of :std too. What they leave out loads with the rest of
// the runtime, here for eval.
write('trim/std.ss', `(import :std/string/misc)
(export shout)
(def (shout s) (string-append (string-trim-prefix "x" s) "!"))`);
write('trim/std.mjs', `import { shout } from './std.ss';
import { gerbil } from 'gerbil-scheme/shared';
const results = [await shout('xab')];
// a name made at run time, which the build can't see
if (process.argv[2] === 'eval') results.push(await gerbil.eval(\`(std/string/misc#string-trim-\${process.argv[3]} "c" "abc")\`));
if (process.argv[2] === 'expr') results.push(await gerbil.eval(process.argv[3]));
// two first uses at once: both wait for the same rest
if (process.argv[2] === 'both') results.push(...await Promise.all(process.argv.slice(3).map((e) => gerbil.eval(e))));
console.log(JSON.stringify(results));`);
const run = async (dir, ...args) =>
  (await promisify(execFile)(process.execPath, [path.join(dir, 'std.js'), ...args])).stdout.trim();
const stdTrimmed = await bundle({ trim: true }, 'std');
const stdModules = await bundle({ trim: { modules: true } }, 'std', 'std-modules');
const code = ({ output }) => output.reduce((size, c) => size + (c.code?.length ?? 0), 0);
const std = ({ output }) => output.find((c) => c.fileName === 'std.js').code;
await test('trim modules, the bundle is smaller', true, () =>
  std(stdModules).length < std(stdTrimmed).length - 1e5);
await test('trim modules, all of it is still there', true, () =>
  code(stdModules) > code(stdTrimmed) - 1e5);
await test('trim modules, what was left out', [true, true], () => [
  stdModules.output.some((c) => /^std-rest-.*\.js$/.test(c.fileName) && c.code.includes('string-trim-suffix')),
  std(stdModules).includes('std/string/misc#string-trim-suffix')]);
await test('trim modules, it runs, also what was left out', '["ab!","ab"]', () => run(stdModules.dir, 'eval', 'suffix'));
// what a scanner of Scheme would miss, each in a fresh process (review of #1732)
for (const expr of [`(if 'yes (std/string/misc#string-trim-suffix "c" "abc") 'no)`,
                    `(|std/string/misc#string-trim-suffix| "c" "abc")`]) {
  await test(`trim modules, eval ${expr}`, '["ab!","ab"]', () => run(stdModules.dir, 'expr', expr));
}
await test('trim modules, two first uses at once', '["ab!","ab","bc"]', () =>
  run(stdModules.dir, 'both', '(std/string/misc#string-trim-suffix "c" "abc")',
      '(std/string/misc#string-trim-prefix "a" "abc")'));
// std-rest.js fails after gerbil-rest.js loaded: what needs neither still runs, what needs
// std-rest.js fails, and doesn't hang
await test('trim modules, without std-rest.js', ['["ab!",3]', true], async () => {
  const dir = `${stdModules.dir}-no-std-rest`;
  fs.cpSync(stdModules.dir, dir, { recursive: true });
  for (const file of fs.readdirSync(dir)) if (/^std-rest-/.test(file)) fs.rmSync(path.join(dir, file));
  return [await run(dir, 'expr', '(+ 1 2)'), await run(dir, 'eval', 'suffix').then(() => false, () => true)];
});
await test('trim modules, it runs without what was left out', ['["ab!"]', true], async () => {
  const dir = `${stdModules.dir}-alone`;
  fs.cpSync(stdModules.dir, dir, { recursive: true });
  for (const file of fs.readdirSync(dir)) if (/-rest-/.test(file)) fs.rmSync(path.join(dir, file));
  return [await run(dir), await run(dir, 'eval', 'suffix').then(() => false, () => true)];
});
await test('trim modules, not in a dev server', null, async () => {
  const p = plugin({ trim: { modules: true } });
  p.configResolved({ command: 'serve' });
  await p.buildStart();
  return p.load.handler(fileURLToPath(import.meta.resolve('gerbil-scheme/std/string/misc')));
});

// trimModules by itself: a module as std.mjs writes it, minified
const { trimModules } = await import('gerbil-scheme/trim');
const sample = `R=>{var a,b,c,d,e,f;R.scope=_=>eval(_);let{_i:I,_m:M,_j:J,_g:G,_module_register:X}=R.names;
a=I("m#used");b=I("m#unused");
M(c=()=>G["m#helper"](),-1,a,!1,!0);J(d=()=>c(),-1);
M(e=()=>d(),-1,b,!1,!0);
M(f=()=>0,-1,I("m#helper"),!1,!0);
X([[I("m")],[],null,1,c,!1])}`;
await test('trimModules, by label and by name', [['m#used', 'm#helper'], ['m#unused']], () => {
  const { kept, removed } = trimModules([{ path: 'm', text: sample }], []);
  return [kept, removed];
});
await test('trimModules, a rest that assigns a variable of the module keeps it', [], () =>
  trimModules([{ path: 'm', text: sample.replace('e=()=>d()', 'e=()=>(f=1,d())') }], [])
    .removed.filter((name) => name === 'm#unused'));
await test('trimModules, the rest of a module', true, () => {
  const { code, rest } = trimModules([{ path: 'm', text: sample }], []);
  return !code.get('m').includes('m#unused') && /^\{\n"m":\(\{[\w,]*\}\)=>\{/.test(rest) &&
    rest.includes('m#unused') && code.get('m').includes('R.trimmed.module("m"');
});

// trim, eval: Scheme that the build hasn't seen, each in a fresh runtime, in a process of its
// own. Eval loads gerbil-rest.js first, as the Scheme may name what was left out, also where a
// scanner can't see it: after a quote, between bars, or in what a macro expands to.
write('trim/eval.mjs', `import { createGerbil } from 'gerbil-scheme/runtime';
if (process.argv[2]) console.log(JSON.stringify(await (await createGerbil()).eval(process.argv[2])));`);
const evalTrimmed = await bundle({ trim: true }, 'eval');
const evalWhole = await bundle({ trim: false }, 'eval');
const evalIn = async (dir, expr) =>
  (await promisify(execFile)(process.execPath, [path.join(dir, 'eval.js'), expr])).stdout.trim();
for (const expr of ['(fxabs -42)', "(if 'yes (fxabs -42) 'no)", '(|fxabs| -42)',
                    '#| fxabs |# (fxabs -42)', '(fxabs (quote -42))', "(case 2 ((1) 'a) ((2) 'b))",
                    '(string->symbol "fxabs")', "(let loop ((i 0)) (if (fx< i 3) (loop (fx+ i 1)) i))"]) {
  await test(`trim, eval ${expr}`, true, async () =>
    await evalIn(evalTrimmed.dir, expr) === await evalIn(evalWhole.dir, expr));
}
await test('trim, eval without gerbil-rest.js, of what is there', ['3', '1'], async () => {
  const dir = `${evalTrimmed.dir}-alone`;
  fs.cpSync(evalTrimmed.dir, dir, { recursive: true });
  for (const file of fs.readdirSync(dir)) if (/-rest-/.test(file)) fs.rmSync(path.join(dir, file));
  return [await evalIn(dir, '(+ 1 2)'), await evalIn(dir, "(car '(1 2))")];
});
// trim-check reads what the bundler made of RTS.trimmed, /* @__PURE__ */ and all
const { cutNames } = await import('gerbil-scheme/trim');
await test('trim, cutNames of the minified bundle', true, () =>
  cutNames(evalTrimmed.output.find((c) => /trimmed=/.test(c.code ?? '')).code).has('fxabs'));
await test('trim, cutNames past an annotation', ['a', 'b'], () =>
  [...cutNames('RTS.trimmed={cut:/* @__PURE__ */ "a,b".split(","),checked:!0}')]);

// js-sync, in a process of its own, as a call that goes wrong can break the whole Gerbil
await test('js-sync', 'all ok', async () => {
  const { stdout, stderr } = await promisify(execFile)(
    process.execPath, [...(globalThis.Deno ? ['run', '-A'] : []), path.join(import.meta.dirname, 'sync.mjs')],
    { timeout: 120_000 }).catch((exn) => exn);
  console.log((stdout ?? '').replace(/^(?!all ok$)(.+)$/gm, '  $1').replace(/\n?all ok\n?$/, ''));
  const result = stdout?.match(/^(all ok|\d+ FAILED)$/m)?.[0];
  if (!result) console.log((stderr ?? '').slice(0, 3000));
  return result ?? 'no result';
});

console.log(failures ? `${failures} FAILED` : 'all ok');
process.exitCode = failures ? 1 : 0;
