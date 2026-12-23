# Seth Horsley's Homebrew tap

## Microbot

A menu bar voice recorder with a rolling audio buffer. Requires Apple Silicon
and macOS Monterey (12) or later.

```sh
brew install --cask sethhorsley/tap/microbot
```

Releases from 0.1.1 are Developer ID signed and Apple-notarized.
Allow microphone access when prompted.

Update with `brew update && brew upgrade --cask microbot`.
Recordings are stored in `~/Documents/Microbot/recordings` and are retained
when the app is uninstalled.

## ClockBar

A menu bar clock with a configurable date and time format and other time zones
when you click it. Requires Apple Silicon and macOS Sonoma (14) or later.

```sh
brew install --cask sethhorsley/tap/clockbar
```

ClockBar is not notarized yet: the first time you open it, go to System Settings >
Privacy & Security and click Open Anyway. Source and releases:
https://github.com/sethhorsley/clockbar
