cask "arroxy" do
  version "1.2.1"

  on_arm do
    sha256 "3875db63beac30a1d2f44307faaefd5a6a1e9ec42a664d40567b9fa34bd6d01a"
    url "https://github.com/Arroxy/Arroxy/releases/download/v#{version}/Arroxy-mac-arm64.dmg"
  end
  on_intel do
    sha256 "c723058b87f87464da9a7db798de9a86320ae1401b2143bba4a665ca7b04b298"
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
