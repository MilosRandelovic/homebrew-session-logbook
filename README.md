# homebrew-session-logbook

Homebrew tap for [Session Logbook](https://github.com/MilosRandelovic/session-logbook), a native macOS app that organizes in-progress work by theme, repository, and responsible coding session.

## Install

```sh
brew tap MilosRandelovic/session-logbook
brew trust MilosRandelovic/session-logbook
brew install --cask session-logbook
```

On first launch, use Session Logbook's setup screen to install the bundled Codex, Claude Code and Grok Build integrations. They can be installed or updated later from **Session Logbook → Settings**. The desktop app does not need to stay open while sessions write to the logbook.

## Update

```sh
brew update
brew upgrade --cask session-logbook
```

`brew upgrade` refreshes taps on its own only when a day has passed since the last refresh (`HOMEBREW_AUTO_UPDATE_SECS`, 86400 seconds by default), so `brew update` first makes sure `brew upgrade` sees a version the tap has offered since Homebrew last refreshed it.

## Uninstall

```sh
brew uninstall --cask session-logbook
```

Add `--zap` to remove the local logbook database as well.

The cask downloads `SessionLogbook.zip` from the app repository's GitHub Releases. Its version and checksum are updated automatically by that repository's release workflow.
