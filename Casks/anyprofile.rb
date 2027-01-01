cask "anyprofile" do
  version "2.2.1"
  sha256 "7336de7885ac0e768f19219aa6e377a7682994d03060b4f03b8db30aaafbe743"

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
