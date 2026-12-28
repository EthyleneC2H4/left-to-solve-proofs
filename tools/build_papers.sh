#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
temporary="$(mktemp -d)"
trap 'rm -rf "$temporary"' EXIT

for source in "$root"/*/latex/main.tex; do
    folder="$(dirname "$(dirname "$source")")"
    work="$temporary/$(basename "$folder")"
    mkdir -p "$work"
    printf 'Building %s\n' "$(basename "$folder")"
    if ! (cd "$(dirname "$source")" &&
        latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir="$work" main.tex) \
        > "$work/build.log" 2>&1; then
        tail -n 70 "$work/build.log"
        exit 1
    fi
    cp "$work/main.pdf" "$folder/proof.pdf"
done
