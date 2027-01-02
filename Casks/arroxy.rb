cask "arroxy" do
  version "1.4.0"

  on_arm do
    sha256 "8c484a9af5af2d69929c5087e1015e8c18888ef03a0bbd91845b66af31347271"
    url "https://github.com/Arroxy/Arroxy/releases/download/v#{version}/Arroxy-mac-arm64.dmg"
  end
  on_intel do
    sha256 "19deb2d1b5f04252bd1b40d3d8b7ed16f8abbf025d3be51b8fd30d1e2daf52ba"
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
