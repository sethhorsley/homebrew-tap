cask "twofold" do
  version "0.1.1"
  sha256 "56d3525ac5db261b72e305d645effeea98a209aad07e72fed262c35c5d1626ce"

  url "https://github.com/sethhorsley/twofold/releases/download/v#{version}/Twofold-#{version}.zip"
  name "Twofold"
  desc "Two-way folder and drive mirroring with a small settings app (Unison inside)"
  homepage "https://github.com/sethhorsley/twofold"

  depends_on :macos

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
    Open Twofold, add a pair of folders, Save, and click Turn on.
    If macOS asks whether Twofold can access removable volumes, allow it.
  EOS
end
