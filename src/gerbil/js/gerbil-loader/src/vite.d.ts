/** The plugin for vite and rollup. trim: in a build, leave out of gerbil.js what the bundle's
    code can't call (it goes to gerbil-rest.js, loaded only if something asks for it). */
export default function gerbil(options?: { trim?: boolean }): {
  name: string;
  transform(this: any, source: string, id: string):
    Promise<{ code: string; map: { mappings: '' } } | null>;
  [hook: string]: any;
};
