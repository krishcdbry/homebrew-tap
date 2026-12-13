cask "control-tower" do
  version "1.2.11"
  sha256 "401536887867fdc61246a54648b4859fa7a11b773432941aa0acd9a4433b88c4"

  url "https://github.com/krishcdbry/ControlTower/releases/download/v#{version}/ControlTower-#{version}.zip"
  name "Control Tower"
  desc "Menu bar app for monitoring AI coding assistant usage"
  homepage "https://github.com/krishcdbry/ControlTower"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ControlTower.app"
  # The app's own copy, so Sparkle updates the CLI along with the app.
  binary "#{appdir}/ControlTower.app/Contents/Helpers/ct"

  zap trash: [
    "~/Library/Application Support/ControlTower",
    "~/Library/Caches/com.krishcdbry.controltower",
    "~/Library/Preferences/com.krishcdbry.controltower.plist",
  ]
end
