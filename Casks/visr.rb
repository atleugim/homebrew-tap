cask "visr" do
  version "0.4.1"
  sha256 "35f0d8bf0acd3affd456f78d5cc9e5601773706c4740e6d1a3950daf5734966f"

  url "https://github.com/atleugim/visr/releases/download/v#{version}/visr-v#{version}-macos-universal.dmg"
  name "Visr"
  desc "Window onto the terminals and coding agents that herdr-core runs"
  homepage "https://github.com/atleugim/visr"

  livecheck do
    url :url
    strategy :github_latest
  end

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
