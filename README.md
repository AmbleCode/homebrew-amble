# Amble for Homebrew

The official [Homebrew](https://brew.sh) tap for [Amble](https://github.com/AmbleCode/amble-releases), the workspace where you run and direct your AI coding agents.

## Install

```sh
brew install --cask AmbleCode/amble/amble
```

That installs Amble into `/Applications`, for both Apple silicon and Intel Macs. It needs macOS 13 (Ventura) or newer.

## Update

Amble updates itself, so you usually don't have to do anything. To update through Homebrew instead:

```sh
brew upgrade --cask AmbleCode/amble/amble
```

## Uninstall

```sh
brew uninstall --cask amble
```

To also remove Amble's settings and saved state:

```sh
brew uninstall --zap --cask amble
```

## What this tap installs

The cask downloads the signed, notarized disk image published on the [Amble releases page](https://github.com/AmbleCode/amble-releases/releases) and checks it against a pinned SHA-256 before installing. The app's bundle is named `Lyre Foundation.app` inside the disk image; the cask installs it as `Amble.app`.

## Trust

Homebrew only trusts the single cask you name when you install with the full `AmbleCode/amble/amble` path. If you'd rather install by short name, run `brew trust --cask AmbleCode/amble/amble` first.

## Help

Questions or problems with the app itself: [AmbleCode/amble-releases](https://github.com/AmbleCode/amble-releases/issues). Problems with this tap: open an issue here.
