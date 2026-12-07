cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.35.0"
  sha256 arm:   "29a9c89b5831153357f55431235ed3b78d68d371d26a04591beee8fe06111b84",
         intel: "f14de63db8108323e5b3cc3bf3ba11c50ad364c381dcb295a7312d07307ac3da"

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
