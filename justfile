set default-list

alias bpa := build-package-assets
alias bra := build-readme-assets
alias bz := build-zine
alias pr := prepare

package-version := shell('tq -f typst.toml --raw "package.version"')
package-name := shell('tq -f typst.toml --raw "package.name"')

work-dir := justfile_directory()

build-dir := '.build'
build-package-dir := f'{{ build-dir }}/preview/{{ package-name }}/{{ package-version }}'

preview-package-dir := f'{{ env('XDG_DATA_HOME', '~/.local/share') }}/typst/packages/preview/{{ package-name }}'

typstyle-config := '--line-width 100 --line-ending lf --wrap-text=fill'
tytanic-config := '--warnings promote'

# GROUP development

# Run development checks.
[group('development')]
check: _justfile-check _format-check spell test

_justfile-check:
    just --fmt --check

_format-check:
    typstyle --check {{ typstyle-config }} .

# Format all Typst files in place.
[group('development')]
format:
    typstyle --inplace {{ typstyle-config }} .

# Run all tests.
[group('development')]
test:
    tt run {{ tytanic-config }}

# Run tests that don't import the package from preview.
[group('development')]
test-here:
    tt run {{ tytanic-config }} -e 'not r:^readme-examples/ and not template()'

# Run spellcheck on project files.
[group('development')]
spell:
    cspell "**/*.{typ,md,toml,nix}" LICENSE justfile .gitignore

# Symlink the package to the Typst data directory.
[group('development')]
symlink: _symlink-list _symlink

[confirm("\n" + f'Symlink `{{ preview-package-dir }}/{{ package-version }}` to `{{ work-dir }}`?')]
_symlink:
    -mkdir -p {{ preview-package-dir }}
    -rm {{ preview-package-dir }}/{{ package-version }}
    ln -s {{ work-dir }} {{ preview-package-dir }}/{{ package-version }}

# Remove package's symlink from the Typst data directory.
[group('development')]
unlink version=package-version: _symlink-list (_unlink version)

[confirm("\n" + f'Remove symlink `{{ preview-package-dir }}/{{ version }}`?')]
_unlink version=package-version:
    -rm {{ preview-package-dir }}/{{ version }}

_symlink-list:
    -ls -la {{ preview-package-dir }}

# GROUP package

# Build assets and run checks to prepare for publish.
[group('package')]
prepare: _format-check spell build test-package check-package

# Run all tests using package in build directory for preview imports.
[group('package')]
test-package: build
    tt run {{ tytanic-config }} --package-path {{ build-dir }}

# Run indicative typst-package-check in build directory.
[group('package')]
[working-directory(build-package-dir)]
check-package: build
    typst-package-check check

# Package files for publish.
[group('package')]
build: clean _build-all-assets
    mkdir -p {{ build-package-dir }}
    cp LICENSE README.md thumbnail.png typst.toml {{ build-package-dir }}/
    mkdir -p {{ build-package-dir }}/src
    cp -r src/* {{ build-package-dir }}/src/
    mkdir -p {{ build-package-dir }}/template
    cp template/* {{ build-package-dir }}/template/
    mkdir -p {{ build-package-dir }}/banner
    cp banner/banner.svg {{ build-package-dir }}/banner/
    mkdir -p {{ build-package-dir }}/guide
    cp guide/guide.svg {{ build-package-dir }}/guide/
    mkdir -p {{ build-package-dir }}/examples
    cp examples/*.typ {{ build-package-dir }}/examples/

# Remove the build directory.
[group('package')]
clean:
    -rm -r {{ build-dir }}

[parallel]
_build-all-assets: build-package-assets build-readme-assets

# GROUP package-assets

# Build package assets.
[group('package-assets')]
[parallel]
build-package-assets: build-thumbnail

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
