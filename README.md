# iamqazolp/homebrew-tap

Official Homebrew tap for [Gradient Zed](https://github.com/iamqazolp/gradient-zed) (macOS Apple Silicon).

## Install

```bash
brew tap iamqazolp/tap
brew install --cask gradient-zed
```

Or in a single command:

```bash
brew install --cask iamqazolp/tap/gradient-zed
```

This installs **Gradient Zed.app** into `/Applications` (side-by-side with vanilla Zed), exposes the `gradient-zed` CLI binary, and clears Gatekeeper quarantine automatically.

## Upgrade

```bash
brew upgrade --cask gradient-zed
```

This tap checks for new `iamqazolp/gradient-zed` releases automatically so `brew upgrade` picks up new builds without manual DMG downloads.

## Uninstall

```bash
brew uninstall --cask gradient-zed
```
