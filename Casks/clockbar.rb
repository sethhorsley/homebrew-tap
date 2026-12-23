cask "clockbar" do
  version "1.0"
  sha256 "6d035035b244a26159ca91b0a677b43a9d1ca982ae7c9b0d6b639560298df39d"

  url "https://github.com/sethhorsley/clockbar/releases/download/v#{version}/ClockBar.zip"
  name "ClockBar"
  desc "Menu bar clock with a configurable format and time zones"
  homepage "https://github.com/sethhorsley/clockbar"

  depends_on macos: :sonoma

  app "ClockBar.app"

  uninstall quit: "com.mrseth.clockbar"

  zap trash: "~/Library/Containers/com.mrseth.clockbar"
end
