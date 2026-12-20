cask "twofold" do
  version "0.1.5"
  sha256 "1ee16c816bc619493414f22109a347e9d5735552e7415adabc96545b4a8a8f54"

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
