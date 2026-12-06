cask "session-logbook" do
  version "0.1.0"
  # Replaced by SessionLogbook's release workflow when the release artifact is built.
  sha256 "a518f1531c572cf21c93dab843850261e4a733fa484f6c4a24fb4be640d59e1e"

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
end
