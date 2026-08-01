cask "external-display-only" do
  version "0.1.0"
  sha256 "ac7fa55fcf6bfc5d9e5b93385398875e00a49005562c6cc3fb788d835af6fef1"

  url "https://github.com/ilyasaftr/ExternalDisplayOnly/releases/download/v#{version}/External.Display.Only-#{version}.dmg"
  name "External Display Only"
  desc "Use your MacBook with an external display; built-in screen off, keyboard backlight dimmed"
  homepage "https://github.com/ilyasaftr/ExternalDisplayOnly"

  depends_on macos: ">= :catalina"

  app "External Display Only.app"

  zap trash: [
    "~/Library/Preferences/com.externaldisplayonly.app.plist",
  ]
end
