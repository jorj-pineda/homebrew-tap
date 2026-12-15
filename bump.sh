#!/bin/sh
# Point a cask at a published YumuZip release: ./bump.sh <version> [stable]
set -eu
tap=$(brew --repository jorj-pineda/tap)
if [ "$(pwd -P)" != "$(cd "$tap" 2>/dev/null && pwd -P)" ]; then
  echo "run this from Homebrew's checkout of the tap: cd \"$tap\"" >&2
  exit 1
fi
version=${1:?usage: ./bump.sh <version> [stable]}
cask=Casks/yumuzip@nightly.rb
name=yumuzip@nightly
online=
if [ "${2:-}" = stable ]; then
  cask=Casks/yumuzip.rb
  name=yumuzip
  online=--online
fi
dmg="YumuZip-$version-macos-universal.dmg"
sum=$(gh release download "v$version" --repo jorj-pineda/YumuZip -p SHA256SUMS.txt -O - |
  awk -v f="$dmg" '$2 == f { print $1 }')
[ -n "$sum" ] || { echo "no checksum for $dmg in v$version's SHA256SUMS.txt" >&2; exit 1; }
sed -i.bak -e "s/^  version \".*\"/  version \"$version\"/" \
  -e "s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$cask"
rm -f "$cask.bak"
brew style --fix "$cask"
brew audit --cask --strict $online "jorj-pineda/tap/$name"
git diff -- "$cask"
