cask "external-display-only" do
  version "0.2.0"
  sha256 "d5b4569f6fe49b33c13cf0b810e74a4ea4f0bd2612ad0336b0abde7f72b29a6a"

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
