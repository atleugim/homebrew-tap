cask "zul" do
  version "0.2.0"
  sha256 "dd501cc364895ee59396fecf91aa78b2627083d23e242132095da89ab1853cb8"

  url "https://github.com/atleugim/zul/releases/download/v#{version}/Zul-#{version}.dmg"
  name "Zul"
  desc "Synced lyrics floating over your screen for whatever is playing"
  homepage "https://github.com/atleugim/zul"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Zul.app"

  # Zul isn't notarized, so Gatekeeper would block its first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Zul.app"]
  end

  uninstall quit: "dev.atleugim.zul"

  zap trash: [
    "~/Library/Caches/dev.atleugim.zul",
    "~/Library/Preferences/dev.atleugim.zul.plist",
  ]
end
