cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.37.2"
  sha256 arm:   "5f4e083d29d33fe4d42d1f0d6e47f28fd7accd5a9437fdc2d3ba7d92114c3cfb",
         intel: "6d7761da8e5098445036c6756935a44d3b6e07e18f473123c8aedc872803a633"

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
