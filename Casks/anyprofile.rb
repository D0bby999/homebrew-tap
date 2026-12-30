cask "anyprofile" do
  version "2.1.3"
  sha256 "cbf56af48265283dbf26aeced75b97607289075ab428149ade5cd1a197917d51"

  url "https://github.com/D0bby999/anyprofile/releases/download/v#{version}/AnyProfile-macos-arm64.dmg"
  name "AnyProfile"
  desc "Local-first antidetect browser, Android VMs, and MCP automation"
  homepage "https://anytools.world/en/anyprofile"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AnyProfile.app"

  zap trash: [
    "~/Library/Application Support/AnyProfile",
    "~/Library/Caches/dev.anyprofile.app",
    "~/Library/Preferences/dev.anyprofile.app.plist",
    "~/Library/Saved Application State/dev.anyprofile.app.savedState",
  ]
end
