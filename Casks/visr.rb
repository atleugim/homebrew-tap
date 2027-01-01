cask "visr" do
  version "0.7.0"
  sha256 "fc538e964c9cd210dea59e78496bded0d7d787012f6294d29b8aef687621708e"

  url "https://github.com/atleugim/visr/releases/download/v#{version}/visr-v#{version}-macos-universal.dmg"
  name "Visr"
  desc "Window onto the terminals and coding agents that herdr-core runs"
  homepage "https://github.com/atleugim/visr"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Visr.app"

  # Visr isn't notarized, so Gatekeeper would block its first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Visr.app"]
  end

  uninstall quit: "dev.visr.app"

  # ~/.config/visr stays: it has the person's own settings, themes and wallpapers.
  zap trash: "~/Library/Preferences/dev.visr.app.plist"
end
