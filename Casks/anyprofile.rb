cask "anyprofile" do
  version "2.0.3"
  sha256 "4eae71155b3ccc79bb9d56300bfe6c38006ab272e7b10951af34221ca2db57b5"

  url "https://github.com/D0bby999/anyprofile/releases/download/v#{version}/AnyProfile-macos-arm64.dmg",
      verified: "github.com/D0bby999/anyprofile/"
  name "AnyProfile"
  desc "Local-first antidetect browser, Android VMs, and MCP automation"
  homepage "https://anytools.world/en/anyprofile"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "AnyProfile.app"

  zap trash: [
    "~/Library/Application Support/AnyProfile",
    "~/Library/Caches/dev.anyprofile.app",
    "~/Library/Preferences/dev.anyprofile.app.plist",
    "~/Library/Saved Application State/dev.anyprofile.app.savedState",
  ]
end
