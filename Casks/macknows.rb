cask "macknows" do
  version "0.1.3"
  sha256 "f2116242524fd5b6da508899e0ccac174ce307b6cb0251c093940d8863511ac5"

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
