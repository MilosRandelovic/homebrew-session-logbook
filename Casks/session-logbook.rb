cask "session-logbook" do
  version "1.0.2"
  # Replaced by SessionLogbook's release workflow when the release artifact is built.
  sha256 "cbab5591d85a4b74c89cd181f1dd4527c727fda114a46af2c68e64ca71eff2c7"

  url "https://github.com/MilosRandelovic/session-logbook/releases/download/v#{version}/SessionLogbook.zip"
  name "Session Logbook"
  desc "Organize in-progress work by theme, repository, and coding session"
  homepage "https://github.com/MilosRandelovic/session-logbook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Session Logbook.app"
  binary "#{appdir}/Session Logbook.app/Contents/MacOS/session-logbook-mcp"

  uninstall quit: "com.milosrandelovic.sessionlogbook"

  zap trash: "~/Library/Application Support/SessionLogbook"

  caveats <<~EOS
    To connect coding agents, open Session Logbook and install its Codex,
    Claude Code and Grok Build integrations when it offers, or later from
    Session Logbook → Settings.
  EOS
end
