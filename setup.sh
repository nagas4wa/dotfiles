#!/bin/sh
set -eu
cd "$(dirname "$0")"

if ! command -v mise >/dev/null 2>&1; then
    export PATH="$HOME/.local/bin:$PATH"
fi

if ! command -v mise >/dev/null 2>&1; then
    installer=$(mktemp)
    trap 'rm -f "$installer"' EXIT
    curl -fsSL https://mise.run -o "$installer"
    sh "$installer"
fi

mise trust
mise dot apply
mise install
