cask "control-tower" do
  version "1.2.9"
  sha256 "e855a9724d19cc22f381a6c6a34944b7060c2be88ce96e84c063cd845364a50f"

  url "https://github.com/krishcdbry/ControlTower/releases/download/v#{version}/ControlTower-#{version}.zip"
  name "Control Tower"
  desc "Menu bar app for monitoring AI coding assistant usage"
  homepage "https://github.com/krishcdbry/ControlTower"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ControlTower.app"
  binary "ct"

  zap trash: [
    "~/Library/Application Support/ControlTower",
    "~/Library/Caches/com.krishcdbry.controltower",
    "~/Library/Preferences/com.krishcdbry.controltower.plist",
  ]
end
