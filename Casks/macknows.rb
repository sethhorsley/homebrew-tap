cask "macknows" do
  version "0.1.5"
  sha256 "2228e9c855a5b559496b805b5cccb4e760a524b6b40271f9b94a1d7ea994a718"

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
