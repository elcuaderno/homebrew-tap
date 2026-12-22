# El Cuaderno Homebrew tap

The Homebrew cask and formula of [Daftar](https://elcuaderno.github.io), from [El Cuaderno](https://github.com/elcuaderno).

## Install

```sh
brew install --cask elcuaderno/tap/daftar
brew install elcuaderno/tap/daftar-cli
```

The full name makes Homebrew trust that cask or formula alone, not the whole tap. To use the short names, trust each one first: `brew tap elcuaderno/tap`, then `brew trust --cask elcuaderno/tap/daftar` or `brew trust --formula elcuaderno/tap/daftar-cli`.

## Casks

| Cask | App | Source |
| --- | --- | --- |
| `daftar` | Daftar: a native macOS app for an Obsidian vault in a Git repository (Apple silicon, macOS 26 or later) | [daftar-mac](https://github.com/elcuaderno/daftar-mac) |

## Formulae

| Formula | Tool | Source |
| --- | --- | --- |
| `daftar-cli` | Daftar on the command line: find, search, tasks, backlinks, broken links, picture cleanup and Git sync for an Obsidian vault (macOS and Linux, Apple silicon, Intel and ARM) | [daftar-linux](https://github.com/elcuaderno/daftar-linux) |

## Notes

Daftar releases are ad-hoc signed and not notarized. The cask removes the quarantine attribute after install, so Gatekeeper lets the app open.

A scheduled workflow checks the latest daftar-mac release every day and bumps the cask version and checksum when a new release is published. The same workflow follows daftar-linux releases for the `daftar-cli` formula.
