/** The plugin for vite and rollup. */
export default function gerbil(options?: {
  /** In a build, leave out of gerbil.js what the bundle's code can't call (it goes to
      gerbil-rest.js, loaded only if something asks for it). */
  trim?: boolean;
  /** Directories of packages to import from; GERBIL_LOADPATH by default. */
  loadPath?: string[];
}): {
  name: string;
  transform(this: any, source: string, id: string):
    Promise<{ code: string; map: { mappings: '' } } | null>;
  [hook: string]: any;
};
