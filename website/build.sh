#!/usr/bin/env bash
# Builds the site into website/_site with a checkout of the documentation generator.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(dirname "$here")"
generator="$(cd "${1:?usage: build.sh <path to pudu-lang-docgen>}" && pwd)"

cd "$root"
pudu run website/Scripts.pudu
pudu run website/Previews.pudu
pudu run website/NativePreviews.pudu

# The generator's server borrows a field Pudu 0.1.3 needs by value; a private copy carries the fix.
cache="$here/.cache/docgen"
rm -rf "$cache"
mkdir -p "$here/.cache"
cp -R "$generator" "$cache"
sed -i.bak 's/written.concat(&answered.body)/written.concat(answered.body)/' "$cache/src/PuduLangDocgen/Serve.pudu"

# The finishing step rewrites pages, so each build starts from nothing.
rm -rf "$here/_site" "$here/.docgen/cache"

cd "$cache"
pudu run examples/Cli.pudu build "$here"

# Colors the code and places every preview in its page, so the browser computes nothing.
cd "$root"
pudu run website/Finish.pudu
