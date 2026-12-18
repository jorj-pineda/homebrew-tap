# YumuZip Homebrew tap

```sh
brew tap jorj-pineda/tap
brew trust jorj-pineda/tap   # Homebrew 7 asks before loading a third-party tap
```

Then install Stable:

```sh
brew install --cask jorj-pineda/tap/yumuzip
```

or Nightly (the two conflict, so pick one):

```sh
brew install --cask jorj-pineda/tap/yumuzip@nightly
```

YumuZip is a light, native client for YouTube Music: https://yumuzip.app/

YumuZip updates itself from Settings > Updates, so the casks say
`auto_updates true` and `brew upgrade` leaves it alone unless you pass
`--greedy`.

## Bumping a cask after a release

The [Bump casks](.github/workflows/bump.yml) workflow does this every six
hours (or on demand from the Actions tab): `auto-bump.sh` points `yumuzip`
at the latest stable release and `yumuzip@nightly` at the highest version
published, as the app's own channels do, and commits the change.

To do it by hand, run this after the GitHub release is published, with `gh`
signed in, from Homebrew's own checkout of the tap so the audit sees the
edited file:

```sh
cd "$(brew --repository jorj-pineda/tap)"
./bump.sh 0.1.5            # Nightly prerelease -> Casks/yumuzip@nightly.rb
./bump.sh 0.2.0 stable     # Stable release     -> Casks/yumuzip.rb
```

It reads the DMG's checksum from the release's `SHA256SUMS.txt`, updates
`version` and `sha256`, and runs `brew style` and `brew audit` on the cask
(offline for Nightly, whose online audit always flags the prerelease).
Commit and push the change.
