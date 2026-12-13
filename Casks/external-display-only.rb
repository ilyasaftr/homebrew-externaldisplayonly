cask "external-display-only" do
  version "0.2.2"
  sha256 "7d14d07cd127173a60e0ebbacfab2c6d547e8b963fc4ab873ca42382e25a5d96"

  url "https://github.com/ilyasaftr/ExternalDisplayOnly/releases/download/v#{version}/External.Display.Only-#{version}.dmg"
  name "External Display Only"
  desc "Turn off the MacBook built-in display and keyboard backlight when docked"
  homepage "https://github.com/ilyasaftr/ExternalDisplayOnly"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "External Display Only.app"

  uninstall quit: "com.externaldisplayonly.app"

  zap trash: "~/Library/Preferences/com.externaldisplayonly.app.plist"

  caveats do
    <<~EOS
      External Display Only is not notarized yet, so macOS may block it on
      first launch. If that happens, open System Settings > Privacy &
      Security and click "Open Anyway" for External Display Only.
    EOS
  end
end
