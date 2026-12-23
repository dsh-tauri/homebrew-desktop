cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.39.1"
  sha256 arm:   "3a727d8e6c0ed509c745b04446228398674f69cf6626dedf44efa825e21f5c13",
         intel: "600eeae4dbfa27d0f322ce87a4efe67b4f0d450b43f3338895553c087b4463e1"

  url "https://github.com/dsh-tauri/deepseek-harness-desktop/releases/download/v#{version}/Deepseek.Harness.Desktop_#{version}_#{arch}.dmg"
  name "Deepseek Harness Desktop"
  desc "Desktop application for DeepSeek Harness"
  homepage "https://github.com/dsh-tauri/deepseek-harness-desktop"

  depends_on :macos

  app "DSH Tauri.app"

  zap trash: [
    "~/Library/Application Support/dsh-tauri",
    "~/Library/Caches/dsh-tauri",
    "~/Library/Preferences/dsh-tauri.plist",
    "~/.dsh",
  ]
end
