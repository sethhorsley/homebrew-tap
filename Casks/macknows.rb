cask "macknows" do
  version "0.1.0"
  sha256 "02d6644780da6241c4f2307a1316faf033de60ba914b96a2a712edf6e9faa88f"

  url "https://github.com/sethhorsley/macknows/releases/download/v#{version}/MacKnows-#{version}.zip"
  name "MacKnows"
  desc "Read-only viewer for Apple's on-device knowledge graph and Biome streams"
  homepage "https://github.com/sethhorsley/macknows"

  depends_on macos: :sequoia

  app "MacKnows.app"

  # Ad-hoc signed, not notarized: drop the download quarantine so Gatekeeper lets it open.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/MacKnows.app"]
  end

  caveats <<~EOS
    MacKnows reads ~/Library/IntelligencePlatform and ~/Library/Biome, which macOS protects.
    Add it in System Settings > Privacy & Security > Full Disk Access, then open it.
  EOS
end
