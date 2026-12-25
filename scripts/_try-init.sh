#!/usr/bin/env bash
set -euo pipefail

version=$(just _version)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pkgs="$tmp/pkgs"
mkdir -p "$pkgs/preview/jilid-artikel"
cp -R "$1" "$pkgs/preview/jilid-artikel/$version"

fail() { printf '%s\n' "$out" "error: $*" >&2; exit 1; }
out=$(typst init --package-path "$pkgs" "@preview/jilid-artikel:$version" "$tmp/project" 2>&1) \
  || fail 'typst init failed'
out=$(cd "$tmp/project" && typst compile --package-path "$pkgs" --ignore-system-fonts main.typ 2>&1) \
  || fail 'the template does not compile'
# this check hides system fonts, and Typst then warns about each default font.
if grep -P '^warning: (?!unknown font family)' <<< "$out"; then
  fail 'the template compiles with warnings'
fi
echo "template compiles cleanly after typst init @preview/jilid-artikel:$version"
