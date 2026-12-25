cask "arroxy" do
  version "1.2.0"

  on_arm do
    sha256 "d28e9ec1bf4bc20a42906ed3520db22ab3565919254bfd6909f44aa6b59bf5d2"
    url "https://github.com/Arroxy/Arroxy/releases/download/v#{version}/Arroxy-mac-arm64.dmg"
  end
  on_intel do
    sha256 "9b487d5f6cc486e7d8f3e7301ba15d6c10972dd3c19c789e0508c16926f65fb8"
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
