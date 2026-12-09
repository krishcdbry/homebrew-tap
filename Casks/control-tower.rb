cask "control-tower" do
  version "1.2.0"
  sha256 "0b074d85af4bde4c92feca30c52eabcf200ca29ecb12b78eb881c1e3a5060f54"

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
