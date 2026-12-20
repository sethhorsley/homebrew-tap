cask "macknows" do
  version "0.1.1"
  sha256 "2ef857fbe30c7002a8a28d0509c69103253085014469fb9921104b564e5d4b09"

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
