# maesil-9/homebrew-tap

Homebrew tap for [Retouch](https://github.com/maesil-9/retouch), a macOS app that lets you control AI agents from the trackpad and brings back jitouch's multitouch gestures.

## Install

```bash
brew install --cask maesil-9/tap/retouch
```

Then open Retouch from the Applications folder and follow the first-run guide. Retouch needs macOS 14 or later.

## Update

```bash
brew upgrade --cask retouch
```

Homebrew quits Retouch during the upgrade. Open it again afterward. Your settings are kept.

## Uninstall

```bash
brew uninstall --cask retouch         # keeps settings and logs
brew uninstall --cask --zap retouch   # also deletes settings and logs
```

Then remove Retouch in System Settings > Privacy & Security > Accessibility.
