cask "macknows" do
  version "0.1.2"
  sha256 "09888b1534d2c4eb820415f612801c05b49879da8806b9012aa3e2edc91385b2"

  url "https://github.com/sethhorsley/macknows/releases/download/v#{version}/MacKnows-#{version}.zip"
  name "MacKnows"
  desc "Read-only viewer for Apple's on-device knowledge graph and Biome streams"
  homepage "https://github.com/sethhorsley/macknows"

  depends_on macos: :sequoia

  app "MacKnows.app"

  caveats <<~EOS
    MacKnows reads ~/Library/IntelligencePlatform and ~/Library/Biome, which macOS protects.
    Add it in System Settings > Privacy & Security > Full Disk Access, then open it.
  EOS
end
