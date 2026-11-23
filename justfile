set default-list

alias bz := build-zine

# GROUP package-assets

# Build template thumbnail.
[group('package-assets')]
build-thumbnail:
    typst compile template/main.typ --pages 1 --ppi 250 thumbnail.png
    oxipng thumbnail.png

# GROUP pocket8zines

# Build zine from source in two steps.
[group('pocket8zines')]
build-zine source pdf=(replace_regex(source, '\..+$', '') + '.pdf') out=pdf:
    touch {{ pdf }}
    typst compile {{ source }} {{ pdf }}
    typst compile {{ source }} {{ out }}
