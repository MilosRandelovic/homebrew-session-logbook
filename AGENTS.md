# Agent Notes — homebrew-session-logbook

This is the Homebrew cask tap for Session Logbook.

- `Casks/session-logbook.rb` downloads `SessionLogbook.zip` from GitHub Releases.
- Do not hand-edit `version` or `sha256`; the app repository's release workflow updates them.
- The cask installs both `Session Logbook.app` and the bundled `session-logbook-mcp` executable.
- Run `brew style Casks/session-logbook.rb` before committing.
