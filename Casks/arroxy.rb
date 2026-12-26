cask "arroxy" do
  version "1.3.0"

  on_arm do
    sha256 "64fdd2e086eb7b220174ebab3754e844b80ca8205f2129df6d64ab9c82b1c843"
    url "https://github.com/Arroxy/Arroxy/releases/download/v#{version}/Arroxy-mac-arm64.dmg"
  end
  on_intel do
    sha256 "9af729aa24dedb1c3e51b71fa0d61a6ab70be00765c00d4f11e06a54bdcfed6f"
    url "https://github.com/Arroxy/Arroxy/releases/download/v#{version}/Arroxy-mac-x64.dmg"
  end

  name "Arroxy"
  desc "Video and audio downloader for YouTube and 2000+ other sites"
  homepage "https://arroxy.com"

  auto_updates true
  # The macOS the app's Electron needs (its LSMinimumSystemVersion, 13.0).
  depends_on macos: :ventura

  app "Arroxy.app"
  binary "#{appdir}/Arroxy.app/Contents/Resources/arroxy"

  zap trash: [
    "~/Library/Application Support/Arroxy",
    "~/Library/Application Support/Arroxy Core",
    "~/Library/Caches/arroxy-app-updater",
    "~/Library/Caches/com.arroxy.app.ShipIt",
    "~/Library/Logs/Arroxy",
    "~/Library/Preferences/com.arroxy.app.plist",
    "~/Library/Saved Application State/com.arroxy.app.savedState",
  ]
end
