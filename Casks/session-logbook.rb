cask "session-logbook" do
  version "1.0.0"
  # Replaced by SessionLogbook's release workflow when the release artifact is built.
  sha256 "a7997941b974cfe9b68d84766273c8d61684beba3b6e6ea74a065d791127ef2a"

  url "https://github.com/MilosRandelovic/session-logbook/releases/download/v#{version}/SessionLogbook.zip"
  name "Session Logbook"
  desc "Organize in-progress work by theme, repository, and coding session"
  homepage "https://github.com/MilosRandelovic/session-logbook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SessionLogbook.app"
  binary "#{appdir}/SessionLogbook.app/Contents/MacOS/session-logbook-mcp"

  uninstall quit: "com.milosrandelovic.sessionlogbook"

  zap trash: "~/Library/Application Support/SessionLogbook"

  caveats <<~EOS
    To connect coding agents, open Session Logbook and install its Codex,
    Claude Code and Grok Build integrations when it offers, or later from
    Session Logbook → Settings.
  EOS
end
