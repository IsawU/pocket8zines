# pocket8zines

Create tiny 8‑page zines from a single sheet of paper.

## Usage

### Using `zine`

Using `zine` lets you pass content positionally to create your zine.

Content will be wrapped in panel‑sized boxes.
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

#### `start-at`

Offset where the layout starts.
Default `0` starts the layout from the front cover page.
For example you can pass `start-at: -1` to start the layout on the back cover page.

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
