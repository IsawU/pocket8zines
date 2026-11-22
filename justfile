set default-list

alias bra := build-readme-assets
alias bz := build-zine

# GROUP package-assets

# Build template thumbnail.
[group('package-assets')]
build-thumbnail:
    typst compile template/main.typ --pages 1 --ppi 250 thumbnail.png
    oxipng thumbnail.png

# GROUP readme-assets

# Build all README assets.
[group('readme-assets')]
[parallel]
build-readme-assets: build-banner build-guide

# Build banner.
[group('readme-assets')]
build-banner:
    typst compile banner/banner.typ --pages 1 banner/banner.svg

# Build the folding guide.
[group('readme-assets')]
build-guide:
    typst compile guide/guide.typ --pages 1 guide/guide.svg

# GROUP pocket8zines

# Build zine from source in two steps.
[group('pocket8zines')]
build-zine source pdf=(replace_regex(source, '\..+$', '') + '.pdf') out=pdf:
    touch {{ pdf }}
    typst compile {{ source }} {{ pdf }}
    typst compile {{ source }} {{ out }}
