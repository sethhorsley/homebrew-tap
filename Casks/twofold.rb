cask "twofold" do
  version "0.1.0"
  sha256 "2d74b2f48963d09b403cca1d9fb0a939918b76eeb5fa6a6dba9f9b0e8162f2e8"

  url "https://github.com/sethhorsley/twofold/releases/download/v#{version}/Twofold-#{version}.zip"
  name "Twofold"
  desc "Two-way folder and drive mirroring with a small settings app (Unison inside)"
  homepage "https://github.com/sethhorsley/twofold"

  depends_on macos: ">= :big_sur"

  app "Twofold.app"
  binary "#{appdir}/Twofold.app/Contents/MacOS/twofold"

  zap launchctl: "com.sethhorsley.twofold",
      trash:     [
        "~/.config/twofold",
        "~/Library/Application Support/Twofold",
        "~/Library/LaunchAgents/com.sethhorsley.twofold.plist",
        "~/Library/Logs/Twofold",
      ]

  caveats <<~EOS
    Twofold isn't notarized yet: the first time you open it, go to
    System Settings > Privacy & Security and click Open Anyway.
    Then add a pair of folders, Save, and click Turn on.
  EOS
end
