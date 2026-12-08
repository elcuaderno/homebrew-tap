# CLAUDE.md

The Homebrew tap of Daftar (`brew tap elcuaderno/tap`): the `daftar` cask (the macOS app, from `elcuaderno/daftar-mac`) and the `daftar-cli` formula (from `elcuaderno/daftar-linux`). The README says what each one is.

## How the files change

- **A release changes them, not a person.** A `v*` tag in `daftar-mac` moves `Casks/daftar.rb`, and a `v*` tag in `daftar-linux` moves `Formula/daftar-cli.rb`: each release job clones this repository with the deploy key "daftar release (notes-linux, notes-mac CI)" (the secret `TAP_DEPLOY_KEY` of both app repositories), sets the version and checksums, and pushes. A push with a deploy key starts this repository's CI.
- **`bump.yaml` is the fallback.** It runs every day at 06:00 UTC and does the same from the latest release of each app.
- **CI taps this checkout as `elcuaderno/tap`** and runs `brew style`, `brew audit` and an install of both. The tap's name comes from the org and the `homebrew-` prefix of the repository: renaming either breaks `brew install elcuaderno/tap/...`.

## Rules

- Do not `brew tap` this checkout or `brew install` from it on the development machine to test a change; push it and let CI run.
- The releases are ad-hoc signed and not notarized, so the cask removes the quarantine attribute after install. Keep that until the app is notarized.
- This repository is public: no key, token, address or real home path.
