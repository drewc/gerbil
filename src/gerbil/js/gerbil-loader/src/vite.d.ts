/** The plugin for vite and rollup. trim: in a build, leave out of gerbil.js what the bundle's
    code can't call (it goes to gerbil-rest.js, loaded only if something asks for it);
    { modules: true }: also out of the modules of :std in the bundle (to std-rest.js). */
export default function gerbil(options?: { trim?: boolean | { modules?: boolean } }): {
  name: string;
  transform(this: any, source: string, id: string):
    Promise<{ code: string; map: { mappings: '' } } | null>;
  [hook: string]: any;
};
