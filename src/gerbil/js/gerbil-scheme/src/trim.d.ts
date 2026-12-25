/** The names in compiled code that may refer to a global: strings, identifiers, symbols. */
export function namesIn(text: string, names?: Set<string>): Set<string>;

/** Trim the unminified gerbil.js to what the names reach; not minified. */
export function trim(source: string, names: Set<string>,
                     options?: { checked?: boolean; modules?: string[] }):
  { code: string; rest: string; kept: string[]; removed: string[] };

/** Trim and minify gerbil.js (trim/gerbil.js in this package) for the code that will run on it.
    checked: the build checked all that code, so runtime.js doesn't search it again. */
export function trimRuntime(source: string, texts: Iterable<string>,
                            options?: { checked?: boolean; modules?: string[] }):
  Promise<{ code: string; rest: string; kept: string[]; removed: string[] }>;

/** The globals that code names, by kind. */
export function referencedNames(text: string):
  { global: Set<string>; entry: Set<string>; export: Set<string>; symbol: Set<string> };

/** The names that trim left out, from the gerbil.js that it made. */
export function cutNames(gerbilJs: string): Set<string>;

/** What the files, [name, text], name of what was left out. */
export function missingNames(cut: Set<string>, files: Iterable<[string, string]>): {
  missing: Map<string, { kinds: Set<string>; files: Set<string> }>;
  symbols: Set<string>;
  totals: { global: Set<string>; entry: Set<string>; export: Set<string> };
  checked: number;
};

/** Where the functions of the modules are in a file of dist/std; null if it isn't as expected. */
export function moduleFunctions(source: string):
  { path: string; start: number; end: number; outer: Set<string> }[] | null;

/** Trim the modules of :std in a bundle to what the rest of its code reaches. code: each
    function trimmed, by path; rest: the source of an object with the rest of each, by path. */
export function trimModules(functions: { path: string; text: string; outer?: Set<string> }[],
                            texts: Iterable<string>):
  { code: Map<string, string>; rest: string; removed: string[]; kept: string[] };
