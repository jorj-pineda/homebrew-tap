#!/bin/sh
# Point each cask at the newest published YumuZip release, the way the app's
# own update channels pick them: Stable is GitHub's latest release, Nightly
# the highest vX.Y.Z of any published release (prerelease or not).
# Runs bump.sh for each cask that is behind; never moves one backwards.
# Needs gh signed in (GH_TOKEN).
set -eu
repo=jorj-pineda/YumuZip
stable=$(gh api "repos/$repo/releases/latest" --jq '.tag_name | ltrimstr("v")')
nightly=$(gh api --paginate "repos/$repo/releases?per_page=100" --jq '
  .[] | select(.draft | not) | .tag_name
      | select(test("^v[0-9]+\\.[0-9]+\\.[0-9]+$")) | ltrimstr("v")' |
  sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1)
current() { sed -n 's/^  version "\(.*\)"$/\1/p' "$1"; }
# True when $1 is a higher version than $2.
newer() {
  [ "$1" != "$2" ] &&
    [ "$(printf '%s\n%s\n' "$1" "$2" | sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1)" = "$1" ]
}
for v in "$stable" "$nightly"; do
  printf '%s\n' "$v" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' ||
    { echo "unexpected version '$v'" >&2; exit 1; }
done
if newer "$stable" "$(current Casks/yumuzip.rb)"; then
  ./bump.sh "$stable" stable
fi
if newer "$nightly" "$(current Casks/yumuzip@nightly.rb)"; then
  ./bump.sh "$nightly"
fi
