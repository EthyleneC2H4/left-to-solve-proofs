#!/usr/bin/env bash
set -euo pipefail

usage() {
    printf 'Usage: %s [all|en|zh]\n' "$0" >&2
    exit 2
}

(( $# <= 1 )) || usage
case "${1:-all}" in
    all) languages=(en zh) ;;
    en|zh) languages=("$1") ;;
    *) usage ;;
esac

root="$(cd "$(dirname "$0")/.." && pwd)"
temporary="$(mktemp -d)"
trap 'rm -rf "$temporary"' EXIT

for source in "$root"/*/latex/main.tex; do
    folder="$(dirname "$(dirname "$source")")"
    for language in "${languages[@]}"; do
        suffix=""
        if [[ "$language" == en ]]; then
            suffix=".en"
        fi
        work="$temporary/$(basename "$folder")/$language"
        mkdir -p "$work"
        printf 'Building %s (%s)\n' "$(basename "$folder")" "$language"
        if ! (cd "$(dirname "$source")" &&
            latexmk -xelatex -interaction=nonstopmode -halt-on-error -Werror \
                -outdir="$work" "main$suffix.tex") > "$work/build.log" 2>&1; then
            tail -n 70 "$work/build.log"
            exit 1
        fi
        cp "$work/main$suffix.pdf" "$folder/proof$suffix.pdf"
    done
done
