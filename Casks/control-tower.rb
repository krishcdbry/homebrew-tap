cask "control-tower" do
  version "1.2.5"
  sha256 "cc62272168b96450ae9d1b10330b16ab2f8e7c3728243e6c11533ae70b9b9bed"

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
