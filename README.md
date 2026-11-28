# pocket8zines

Create tiny 8‑page zines from a single sheet of paper.

## Usage

### Using `template`

Using `template` allows you to create zines as you normally would any other Typst document.

Invoking `#show: template()` in a document creates a page where the zine will be laid out
and sets up the following pages to have the correct size of one zine panel.
Compile that document to a PDF file, pass its path to `#show: template(pdf: path("the-file.pdf"))`
and compile again to get a PDF with the laid out zine.
[_Configuring zines &rarr;_](#configuring-zines)

```typ
#import "@preview/pocket8zines:0.1.0": template

#set page(margin: 10mm, flipped: true) // Set up combined page.

#show: template(
  // pdf: "main.pdf", // Uncomment this line after building the PDF.
)

#set page() // Set up individual pages.

// Write your document content here as you normally would.
```

You can create single‑page covers or centerfolds by setting up custom page size.
You can use `panel-size()` for that.

```typ
#context page(width: panel-size().width * 2)[
  CENTERFOLD
]
```

### Using `preview`

Use `preview` to lay out prepared PDF documents as zines.

Pass path to your PDF file in `preview(pdf: path("the-file.pdf"))`.
The PDF pages must be the correct size for the zine.
[_Configuring zines &rarr;_](#configuring-zines)

```typ
#import "@preview/pocket8zines:0.1.0": preview

#set page(margin: 10mm, flipped: true)

#preview(
  pdf: (
    path: path("document.pdf"),
    start: 1,
  ),
)
```

### Using `zine`

Using `zine` lets you pass content positionally to create your zine.

By default content will be wrapped in panel‑sized boxes.
If you specify `freeform: true`, you can pass arbitrarily sized content,
that will be laid out side by side.
[_Configuring zines &rarr;_](#configuring-zines)

```typ
#import "@preview/pocket8zines:0.1.0": zine

#set page(margin: 10mm, flipped: true)

#zine(
  [FRONT],
  [1],
  [2],
)
```

### Configuring zines

#### `pdf`

Components that take `pdf` as an argument lay out your PDF file as a zine.
Files must be passed with a `path` constructor like `path("path-to-file.pdf")`.
The file must exist or build will fail.
By default path is `none` which will render layout hints.

You can also pass a `dictionary` with keys:

- `path` The path to your PDF file as described above.
- `start` The 1‑indexed PDF page to lay out first.
  The default `auto` will set this to either 2 or 3 if `strokes-back` is `true`.
- `pages` The number of pages to lay out.
  The default `auto` will try to get the number of pages in the PDF file
  and attempt to fill the zine panels.

#### `start-at`

Offset where the layout starts.
Default `0` starts the layout from the front cover page.
If you want a continuous cover art (back + front),
you can pass `start-at: -1` to start the layout on the back cover page.

#### `stroke`

Pass `stroke` type value to set all strokes or pass a `dictionary` with any of:

- `trim` The stroke around the zine just inside the page margins.
- `fold` The three short fold lines.
- `centerline` The one long fold line.
- `cut` The part of centerline that you need to cut while folding.
- `rest` The default for any strokes that you didn't specify.

#### `strokes-back`

Pass `true` to place strokes on a separate page for two‑sided printing
to hide them on the back side.

## Package development

[Authoring Typst packages](https://github.com/typst/packages/tree/main)

### Tools

- [Nix](https://nixos.org/) development Flake `flake.nix` (run `nix develop` to activate)
- [just](https://github.com/casey/just) as a command runner (run `just` to see what's available)
- [Oxipng](https://github.com/oxipng/oxipng) for optimizing template thumbnail file size
- [Typst package check](https://github.com/typst/package-check) for typical package issues checking
- [Tytanic](https://github.com/typst-community/tytanic) for package tests
- [typstyle](https://github.com/typstyle-rs/typstyle) for formatting
- [Tinymist](https://github.com/Myriad-Dreamin/tinymist) as language server for development
  and for doc comment conventions
- [CSpell](https://github.com/streetsidesoftware/cspell) for spellchecking
