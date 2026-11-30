cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.34.1"
  sha256 arm:   "f12883611f21400b79d49cc8fc56e4662bb6a270105a5ff733715562e8bed5d2",
         intel: "9b961fb221ba71c75a303b52e283090b8df3db8c4f96c1eb5cd6896f04e786dd"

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
