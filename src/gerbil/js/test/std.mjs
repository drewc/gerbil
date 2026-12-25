// Run the tests of the standard library in JavaScript:
//   node test/std.mjs [-j <tests at once>] [-t <seconds for each>] [-v] [<test> ...]
// where a test is for instance encoding/json/json-test. By default it runs all that can work
// here, and exits with 1 when one fails that isn't in KNOWN. Some have limits of a few seconds, so
// one that fails next to others runs again alone at the end. It needs the dist of
// gerbil-scheme. BUN=<path> or DENO=<path> runs them in these instead of node.
import { spawn } from 'child_process';
import fs from 'fs';
import os from 'os';
import path from 'path';

const src = path.resolve(import.meta.dirname, '../../..');
const std = path.join(src, 'std');

// These need what JavaScript doesn't have here, such as processes for openssl, or aren't ported.
// djot-test takes over 6 minutes, and djot/conformance-test covers the parser.
const SKIP = new RegExp('^(ffi|interactive-test|make|shell|os/(?!socket|sockaddr)|db/postgresql|net/(ssl|smtp|repl)|' +
  'ensemble/(network/tls|keystore/persistent)|text/markup/djot-test)\\b');

// The tests that fail, and why
const KNOWN = {
  'cli/getopt-test': 'exit',
  'cli/multicall-test': 'exit',
  'cli/print-exit-test': 'exit',
  'debug/heap-test': 'the heap of the C runtime',
  'encoding/zlib-test': 'the FFI, as it compiles the C side of zlib from source',
  'ensemble/agent-test': 'signals',
  'ensemble/client-test': 'processes',
  'ensemble/client/shell-test': 'pseudo-terminals',
  'ensemble/host/addrbook/db-test': 'write-ahead logs in SQLite',
  'ensemble/host/components-test': 'write-ahead logs in SQLite',
  'ensemble/host/resolver/resolver-test': 'write-ahead logs in SQLite',
  'ensemble/network/listener-test': 'symbolic links',
  'ensemble/server/config-test': 'the linux feature, which the library was compiled with',
  'ensemble/server/runner-test': 'processes',
  'ensemble/server/server-test': 'processes',
  'ensemble/server/util-test': 'write-ahead logs in SQLite',
  'ensemble/svc/sys/cap-test': 'processes',
  'ensemble/svc/sys/exec-test': 'signals',
  'ensemble/svc/sys/fs-test': 'processes',
  'ensemble/svc/sys/inspect-test': 'processes',
  'ensemble/svc/sys/loader-test': 'processes',
  'ensemble/svc/sys/logger/files-test': 'processes, for gzip',
  'ensemble/svc/sys/repl-test': 'processes',
  'ensemble/svc/sys/resolver-test': 'write-ahead logs in SQLite',
  'log/rotate-test': 'processes, for gzip',
  'misc/process-test': 'processes',
  'number/prime-test': 'processes',
  'string/path-test': 'files in memory to check the directory before ..',
  'sync/wg-test': 'processes'
};

// The tests that need more time than -t, in seconds: alone they take 100 to 280 s, and
// longer next to others
const SLOW = {
  'ensemble/host/host-test': 400,
  'ensemble/host/outbound-test': 400,
  'ensemble/host/resolver-integration-test': 400,
  'ensemble/network/connection-framed-test': 400,
  'ensemble/network/connection-transport-test': 400,
  'ensemble/network/network-api-test': 400,
  'ensemble/network/renewal-protocol-test': 400,
  'ensemble/network/renewal-test': 400
};

// the files that tests read or include, apart from modules of the library
const DATA = /(-support\.ss|\.proto|testdata\/.*|test-data\/.*|fixtures\/.*|text\/parser\/ll1\.ss|ensemble\/network\/.*\.ss|ensemble\/ucan\/.*\.json|ports-test\.data)$/;

// The same for a single test. A module's source hides the compiled module, so the others can't have these.
const HOST = ['base', 'host', 'sender'].map((name) => `ensemble/host/${name}.ss`);
const SOURCES = {
  'ensemble/host/config-test': ['ensemble/host/config.ss'],
  'ensemble/host/host-test': HOST,
  'ensemble/host/inbound-test': HOST,
  'ensemble/host/input-test': ['ensemble/host/input.ss'],
  'ensemble/host/outbound-test': HOST,
  'ensemble/host/output-test': ['ensemble/host/output.ss'],
  'ensemble/host/resolver-integration-test': HOST,
  'ensemble/host/resolver/resolver-test': ['ensemble/host/resolver/resolver.ss']
};

// Run one test here. The result is the exit code: 0 for ok, EMPTY when it has nothing to run, for
// instance without SQLite.
const EMPTY = 3;
async function runTest(test) {
  const { createGerbil } = await import('../gerbil-scheme/dist/index.js');
  const { library } = await import('../gerbil-scheme/dist/std/index.js');
  const gerbil = await createGerbil({ disk: fs, stdout: (text) => process.stdout.write(text),
                                      stderr: (text) => process.stdout.write(text) });
  const copy = (file) => gerbil.fs.writeFileSync(`/gerbil/lib/std/${file}`,
                                                 fs.readFileSync(path.join(std, file), 'utf8'));
  // Unix sockets are on the disk, so their directories have to be there too
  for (const name of ['mkdirSync', 'rmdirSync', 'unlinkSync']) {
    const inMemory = gerbil.fs[name];
    gerbil.fs[name] = (file, ...args) => {
      let failure;
      try { inMemory(file, ...args); } catch (exn) { failure = exn; }
      try {
        if (file.startsWith('/tmp/')) { fs[name](file, ...args); return; }
      } catch { /* it is only in memory */ }
      if (failure) throw failure;
    };
  }
  copy('gerbil.pkg');
  for (const file of fs.readdirSync(std, { recursive: true })) {
    if (DATA.test(file) && fs.statSync(path.join(std, file)).isFile()) copy(file);
  }
  SOURCES[test]?.forEach(copy);
  const file = `${test}.ss`;
  copy(file);
  const text = fs.readFileSync(path.join(std, file), 'utf8');
  // A relative import is a file, so these have to be there. Some aren't in the library.
  for (const [, name] of text.matchAll(/[\s("](\.\.?\/[\w./-]+)/g)) {
    const module = path.join(path.dirname(test), name);
    const compiled = await library(`std/${module}`, true);
    if (compiled) await gerbil.load(compiled);
    else if (fs.existsSync(path.join(std, `${module}.ss`))) copy(`${module}.ss`);
  }
  // what it exports can depend on the configuration, so ask the expander
  const exports = (await gerbil.eval(`
    (import :gerbil/expander)
    (call-with-output-string
     (lambda (out)
       (for-each (lambda (export)
                   (when (module-export? export)
                     (display (module-export-name export) out)
                     (newline out)))
                 (module-context-export (import-module "/gerbil/lib/std/${file}")))))`)).split('\n');
  const suites = exports.filter((name) => /test$/.test(name));
  const [setup, cleanup] = ['test-setup!', 'test-cleanup!'].map((name) => exports.includes(name) ? name : 'void');
  const names = [...suites, setup, cleanup].filter((name) => name !== 'void');
  if (suites.length === 0) return EMPTY;
  const result = await gerbil.eval(`
    (import :std/test :std/test/base (only-in "/gerbil/lib/std/${file}" ${names.join(' ')}))
    (let (result (test-run! (TestHarness "js" (TestConfig verbosity: 5 capture-output?: #f)
                              [(TestModule "${test}" (filter TestSuite? [${suites.join(' ')}]) [] ${setup} ${cleanup})])))
      (force-output)
      (test-result-ok? result))`);
  return result === true ? 0 : 1;
}

if (process.argv[2] === '--run') {
  // an error can leave gerbil waiting, so always exit
  runTest(process.argv[3]).catch((exn) => { console.log(exn.message); return 1; })
    .then((code) => process.exit(code));
} else {
  const options = { '-j': Math.min(8, os.availableParallelism()), '-t': 120 };
  let verbose = false;
  let tests = [];
  for (let args = process.argv.slice(2); args.length;) {
    const arg = args.shift();
    if (arg in options) options[arg] = Number(args.shift());
    else if (arg === '-v') verbose = true;
    else tests.push(arg.replace(/^std\/|\.ss$/g, ''));
  }
  if (!tests.length) {
    tests = fs.readdirSync(std, { recursive: true }).filter((file) => file.endsWith('-test.ss'))
      .map((file) => file.slice(0, -'.ss'.length)).filter((test) => !SKIP.test(test)).sort();
  }
  const { BUN, DENO, NODE } = process.env;
  const [command, ...flags] = BUN ? [BUN] : DENO ? [DENO, 'run', '-A']
    : [NODE ?? 'node', '--max-old-space-size=2000'];

  const run = (test) => new Promise((resolve) => {
    let output = '';
    const start = Date.now();
    const child = spawn(command, [...flags, import.meta.filename, '--run', test]);
    const limit = Math.max(options['-t'], SLOW[test] ?? 0);
    const timer = setTimeout(() => { output += `\nstopped after ${limit} s`; child.kill('SIGKILL'); },
                             limit * 1000);
    for (const stream of [child.stdout, child.stderr]) {
      stream.setEncoding('utf8').on('data', (text) => { output += text; });
    }
    child.on('error', (error) => { output += error.message; });
    child.on('close', (code) => {
      clearTimeout(timer);
      resolve({ code, output, seconds: Math.round((Date.now() - start) / 1000) });
    });
  });

  const counts = { ok: 0, empty: 0, known: 0, FAIL: 0 };
  let cases = 0;
  let again = options['-j'] > 1 && tests.length > 1 ? [] : undefined;
  const next = async () => {
    for (let test; (test = tests.shift());) {
      const { code, output, seconds } = await run(test);
      const passed = output.match(/^CASE-OK/gm)?.length ?? 0;
      const kind = code === EMPTY || code === 0 && !/^SUITE/m.test(output) ? 'empty' : code === 0 && passed > 0 ? 'ok' : Object.hasOwn(KNOWN, test) ? 'known' : 'FAIL';
      if (kind === 'FAIL' && again) {
        again.push(test);
        console.log('again', test, `${passed} cases, ${seconds} s`);
        continue;
      }
      counts[kind]++;
      cases += passed;
      console.log(kind.padEnd(5), test, `${passed} cases, ${seconds} s`, kind === 'known' ? `(needs ${KNOWN[test]})` : '');
      if (verbose) console.log(output);
      else if (kind === 'FAIL') {
        const lines = output.split('\n').filter((line) => /ERROR|FAIL|Error|stopped/.test(line));
        console.log((lines.length ? lines : output.split('\n').slice(-8)).slice(0, 8)
                      .map((line) => `      ${line.slice(0, 200)}`).join('\n'));
      }
    }
  };
  await Promise.all(Array.from({ length: options['-j'] }, next));
  if (again?.length) {
    tests = again;
    again = undefined;
    await next();
  }
  console.log(`${counts.ok} passed, with ${cases} cases in all, ${counts.empty} empty, ${counts.known} failed as expected, ${counts.FAIL} FAILED`);
  process.exitCode = counts.FAIL ? 1 : 0;
}
