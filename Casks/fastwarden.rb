cask "fastwarden" do
  version "0.2.0"
  sha256 "c4768fc5cc68d8118adf16c43675a75096cb961ee7293067b92ea9960daf874b"

  url "https://github.com/TimotheFCN/rbw-desktop/releases/download/#{version}/rbw-desktop-macos-universal.dmg"
  name "Fastwarden"
  desc "Fast desktop client for Bitwarden and Vaultwarden"
  homepage "https://github.com/TimotheFCN/rbw-desktop"

  depends_on macos: :monterey

  app "Fastwarden.app"

  uninstall quit: "io.github.timothefcn.RbwDesktop"

  zap trash: [
    "~/Library/Application Support/io.github.timothefcn.RbwDesktop",
    "~/Library/Caches/io.github.timothefcn.RbwDesktop",
    "~/Library/Saved Application State/io.github.timothefcn.RbwDesktop.savedState",
  ]

  caveats <<~EOS
    Fastwarden isn't notarized by Apple yet, so macOS blocks its first launch.
    Open System Settings, Privacy & Security, and choose Open Anyway next to
    Fastwarden. Or clear the download flag:
      xattr -dr com.apple.quarantine /Applications/Fastwarden.app
  EOS
end
