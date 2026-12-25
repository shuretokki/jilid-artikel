TYP_PATHS := "lib.typ src tests template scripts"
CODE_WIDTH := "72"

# if README.md links to an asset outside these paths, include that asset too.
PACKAGE_FILES := "LICENSE README.md typst.toml thumbnail.png lib.typ src template"

alias fmt := fmt-write
alias t := test

# regenerate thumbnail.png from template/main.typ
[group("typst")]
@thumbnail:
    just _typst compile template/main.typ thumbnail.png --pages 1 --ppi 144

[doc("Preview a file live, with its @preview import pointed at this checkout")]
[group("typst")]
[positional-arguments]
[script("bash", "-euo", "pipefail")]
@watch file="template/main.typ":
    just _typst watch "$1"

# test a package from HEAD without touching a packages checkout
[group("release")]
@test-package:
    bash scripts/test-package.sh

# run every Typst check
[group("checks")]
typst-check: docs-check _typst-parallel-checks

# run these after `docs-check` fills Typst's package cache. parallel downloads of one package can fail.
[parallel]
_typst-parallel-checks: typst-format-check shellcheck typst-lint test

# check Typst file formatting
[group("checks")]
@typst-format-check:
    typstyle --check --line-width {{ CODE_WIDTH }} {{ TYP_PATHS }}

# format every .typ file in place
[group("fixes")]
@fmt-write:
    typstyle -i --line-width {{ CODE_WIDTH }} {{ TYP_PATHS }}

# lint Bash scripts
[group("checks")]
[script("bash", "-euo", "pipefail")]
@shellcheck:
    shellcheck scripts/*.sh

# check a package from HEAD with Typst Universe tooling
[group("checks")]
@package-check:
    bash scripts/package-check.sh

# lint test entry points with tinymist
[group("checks")]
@typst-lint:
    bash scripts/_lint.sh

# check that every public function and parameter has a description
[group("checks")]
@docs-check:
    typst eval --root . 'import "/scripts/docs-check.typ"'

# compare tests with their reference images using bundled fonts. `test-package` compiles template/ instead, because its default fonts are not bundled.
[group("test")]
[positional-arguments]
[script("bash", "-euo", "pipefail")]
@test *args:
    tt run --expression 'not template()' --warnings promote "$@"

# accept current output as reference images
[group("test")]
[positional-arguments]
[script("bash", "-euo", "pipefail")]
@test-update *args:
    tt update --warnings ignore "$@"

# run a typst command with its @preview import pointed at this checkout
[positional-arguments]
[script("bash", "-euo", "pipefail")]
@_typst command *args:
    bash scripts/_typst.sh "$@"

# read a package version from typst.toml
[script("bash", "-euo", "pipefail")]
@_version:
    grep -m1 '^version' typst.toml | cut -d'"' -f2

[doc("Keep README asset links working in published packages.")]
[positional-arguments]
[script("bash", "-euo", "pipefail")]
@_docs ref="":
    if [ -n "$1" ]; then git show "$1:README.md"; else cat README.md; fi |
        awk '{while (match($0, /\]\(docs\/[^)#]*/)) {print substr($0, RSTART + 2, RLENGTH - 2); $0 = substr($0, RSTART + RLENGTH)}}' |
        sort -u

# check Typst Universe package rules
@_validate:
    bash scripts/_validate.sh

# copy package files from HEAD into `dest`
[positional-arguments]
[script("bash", "-euo", "pipefail")]
@_stage dest:
    bash scripts/_stage.sh "$1"

# test a starter document without system fonts to match web app behavior
[positional-arguments]
[script("bash", "-euo", "pipefail")]
@_try-init root:
    bash scripts/_try-init.sh "$1"
