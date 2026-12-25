# Markup: the base

`markup/base` is what the parsers of the markup languages have in common: the tree they make, the
passes over it, and the renderer. There is no markup language called "base". The languages are
beside it:

| Directory | Language | Module |
|---|---|---|
| [`../djot`](djot.md) | [Djot](https://djot.net) | `:std/text/markup/djot` |
| `../md` | Markdown, in its dialects | `:std/text/markup/md` |
| [`../txi`](txi.md) | [Texinfo](https://www.gnu.org/software/texinfo/) | `:std/text/markup/txi` |
| `../org` | Org mode (to come) | `:std/text/markup/org` |

Each language parses its own syntax, makes nodes of its own classes, and renders with
`markup->html`.

```scheme
> (import :std/text/markup/md :std/text/markup/base/render)
> (markup->html (string->md "Hello *world*."))
"<p>Hello <em>world</em>.</p>\n"
```

## The modules

| Module | What it has |
|---|---|
| `base/ast` | the classes of the nodes and of the document, and `MarkupResourceError` |
| `base/text` | `inline-string-content`, the plain text of nodes, and `normalize-reference-label` |
| `base/document` | the passes over a whole document: `check-document-nesting!`, `collect-definitions!`, `finalize-headings!` and `sectionize!` |
| `base/render` | `markup->html-fragment` and `markup->html` |

## The hierarchy

Everything in `base/ast` is named `markup-`. A language has a final subclass of each kind of node,
with its own prefix instead: `markup-paragraph` is the parent of `djot-paragraph`, `md-paragraph`
and, later, `org-paragraph`. So the directory, the name and the type say the same thing.

```
markup-node                          attributes auto-attributes source
├── markup-container                 children
│   ├── markup-document              references auto-references footnotes
│   │   ├── djot-document
│   │   └── md-document              front-matter
│   ├── markup-paragraph
│   │   ├── djot-paragraph
│   │   └── md-paragraph
│   ├── markup-heading               level
│   ├── markup-link                  destination reference
│   └── ...
├── markup-textual                   text
│   ├── markup-text
│   ├── markup-verbatim
│   ├── markup-code-block            language
│   └── ...
├── markup-thematic-break
└── ...
```

`markup-source-range` and `markup-attribute` are the values in the slots of nodes, not nodes.

### Where to use which

- **Make** the nodes of the language: `make-md-paragraph`, `make-djot-emph`. Every parser makes
  only its own nodes.
- **Test and read** the nodes with the `markup-` names: `markup-heading?`,
  `markup-heading-level`, `markup-container-children`. They work for every language. The names of a
  language, such as `djot-heading?`, are for when only that language will do.
- **Extend** a language by adding slots to its own class, as `md-document` has `front-matter`.
  The other languages don't see them.

The renderer, the passes and `inline-string-content` use only the `markup-` names, so they work
for a document of any language.

## The kinds of nodes

The kinds come from Djot, which has the most of them. A language uses those it has syntax for.

| | Kinds |
|---|---|
| Document | `document` `section` `reference` `footnote` |
| Blocks | `paragraph` `heading` `thematic-break` `block-quote` `div` `code-block` `raw-block` `display-math` |
| Lists | `bullet-list` `ordered-list` `task-list` `list-item` `task-list-item` `definition-list` `definition-list-item` `term` `definition` |
| Tables | `table` `caption` `row` `cell` |
| Inlines | `text` `emph` `strong` `mark` `insert` `delete` `superscript` `subscript` `span` `verbatim` `inline-math` `raw-inline` `symbol` `smart-punctuation` `double-quoted` `single-quoted` |
| Links | `link` `image` `url` `email` `footnote-reference` |
| Breaks | `soft-break` `hard-break` `nonbreaking-space` |

The slots of each are in [`../djot.md`](djot.md#syntax-tree), with `markup-` for `djot-`.

## The passes

A parser makes the tree; these then finish it. They are procedures of `base/document`, and the
language passes what is its own:

| Pass | Does | Djot | Markdown |
|---|---|---|---|
| `(check-document-nesting! nodes depth)` | raises `MarkupResourceError` past 512 levels | yes | |
| `(collect-definitions! document)` | moves references and footnotes from the tree to the document | yes | |
| `(finalize-headings! document make-reference heading-id)` | gives headings ids, and makes the references that link `[Heading]` to them | Djot ids: `Syntax-and-Running` | GitHub ids: `syntax-and-running` |
| `(sectionize! document make-section)` | puts each heading and what follows it in a `section` | yes | yes |

## Markdown and its dialects

The Markdown parser is `../md.ss`, with `../md/block.ss` for the blocks, `../md/inline.ss` for the
inlines, a parsec grammar, and `../md/dialect.ss` for what it parses. A dialect is CommonMark and
a set of extensions, each a slot of `md-dialect`:

| Preset | Extensions |
|---|---|
| `commonmark` | none |
| `gfm` | tables, task lists, strikethrough, autolinks, footnotes, math |
| `vuepress` | `gfm`, `:::` containers and front matter |
| `pandoc` | tables, task lists, strikethrough, footnotes, containers, front matter, `{#id .class}`, definition lists, math, `^sup^`, `~sub~`, smart punctuation |
| `markdown-extra` | tables, footnotes, `{#id .class}`, definition lists |
| `obsidian` | `gfm`, front matter, `==mark==`, `[[wiki links]]` |
| `gerbil-docs` | `vuepress`, `{#id .class}` and sections: the docs of this tree, and the default |

`new-md-dialect` makes another from one of them, changing only what it is given:

```scheme nocheck
> (string->md text dialect: (new-md-dialect base: gfm math?: #f smart-punctuation?: #t))
```

## The renderer

`markup->html-fragment` makes the nodes of `:std/text/markup/html`, and `markup->html` the text.
It is `MarkupRender`, an interface with a method for each kind, implemented for the `markup-`
classes. A subclass gets the method of its parent, so a language renders differently only where it
implements `MarkupRender` for its own class.

`djot->html` and `md->html` are `markup->html` for a document of their language.
