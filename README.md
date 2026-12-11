# nwaoga/homebrew-tap

Homebrew tap for [Gitify](https://github.com/nwaoga/gitify-downloads), a local-first desktop Git client.

## Install

```bash
brew install --cask nwaoga/tap/gitify-desktop
```

The cask is named `gitify-desktop` because the official Homebrew cask `gitify` is a different app (a GitHub notifications client).

## First launch (unsigned build)

Gitify's macOS builds are not signed or notarised by Apple, so macOS may block the app the first time it opens. If that happens, run:

```bash
xattr -cr /Applications/Gitify.app
```

or right-click `Gitify.app` and choose **Open**.

## Upgrade

```bash
brew upgrade --cask gitify-desktop
```
