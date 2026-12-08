# El Cuaderno Homebrew tap

The Homebrew cask and formula of [Daftar](https://elcuaderno.github.io), from [El Cuaderno](https://github.com/elcuaderno).

## Install

```sh
brew tap elcuaderno/tap
brew trust elcuaderno/tap
brew install --cask daftar
brew install daftar-cli
```

Homebrew loads casks from a third-party tap only after you trust it with `brew trust`.

## Casks

| Cask | App | Source |
| --- | --- | --- |
| `daftar` | Daftar: a native macOS app for an Obsidian vault in a Git repository (Apple silicon, macOS 15 or later) | [daftar-mac](https://github.com/elcuaderno/daftar-mac) |

## Formulae

| Formula | Tool | Source |
| --- | --- | --- |
| `daftar-cli` | Daftar on the command line: find, search, tasks, backlinks, broken links, picture cleanup and Git sync for an Obsidian vault (macOS and Linux, Apple silicon, Intel and ARM) | [daftar-linux](https://github.com/elcuaderno/daftar-linux) |

## Notes

Daftar releases are ad-hoc signed and not notarized. The cask removes the quarantine attribute after install, so Gatekeeper lets the app open.

A scheduled workflow checks the latest daftar-mac release every day and bumps the cask version and checksum when a new release is published. The same workflow follows daftar-linux releases for the `daftar-cli` formula.
