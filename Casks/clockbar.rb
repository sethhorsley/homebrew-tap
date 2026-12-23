cask "clockbar" do
  version "0.2.0"
  sha256 "f27151a4bb86c2196947ea5735640ad69e346e92a4c795a8fbc0d32e117af1c8"

  url "https://github.com/sethhorsley/clockbar/releases/download/v#{version}/ClockBar.zip"
  name "ClockBar"
  desc "Menu bar clock with a configurable format and time zones"
  homepage "https://github.com/sethhorsley/clockbar"

  depends_on macos: :sonoma

  app "ClockBar.app"

  uninstall quit: "com.mrseth.clockbar"

  zap trash: "~/Library/Containers/com.mrseth.clockbar"

  caveats <<~EOS
    ClockBar is not notarized by Apple, so macOS blocks it the first time you open it.
    Open it once, then go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
