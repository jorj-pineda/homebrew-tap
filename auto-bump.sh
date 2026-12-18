#!/bin/sh
# Point each cask at the newest published YumuZip release, the way the app's
# own update channels pick them: Stable is GitHub's latest release, Nightly
# the highest vX.Y.Z of any published release (prerelease or not).
# Runs bump.sh for each cask that is behind. Needs gh signed in (GH_TOKEN).
set -eu
repo=jorj-pineda/YumuZip
stable=$(gh api "repos/$repo/releases/latest" --jq '.tag_name | ltrimstr("v")')
nightly=$(gh api "repos/$repo/releases?per_page=30" --jq '
  [.[] | select(.draft | not) | .tag_name
       | select(test("^v[0-9]+\\.[0-9]+\\.[0-9]+$")) | ltrimstr("v")]
  | sort_by(split(".") | map(tonumber)) | last // empty')
current() { sed -n 's/^  version "\(.*\)"$/\1/p' "$1"; }
for v in "$stable" "$nightly"; do
  printf '%s\n' "$v" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' ||
    { echo "unexpected version '$v'" >&2; exit 1; }
done
if [ "$(current Casks/yumuzip.rb)" != "$stable" ]; then
  ./bump.sh "$stable" stable
fi
if [ "$(current Casks/yumuzip@nightly.rb)" != "$nightly" ]; then
  ./bump.sh "$nightly"
fi
