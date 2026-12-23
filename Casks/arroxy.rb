cask "arroxy" do
  version "1.0.1"

  on_arm do
    sha256 "0948c701074cb58b40dab7e649b96241b822e8028cf40c88e09d17061489804c"
    url "https://github.com/Arroxy/Arroxy/releases/download/v#{version}/Arroxy-mac-arm64.dmg"
  end
  on_intel do
    sha256 "a7b64c7511187813ce719f1af3000611fbc69fd3b891f9d180ab8e8d2c63cc19"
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
