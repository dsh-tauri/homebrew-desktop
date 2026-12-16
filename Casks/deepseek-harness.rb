cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.38.1"
  sha256 arm:   "d7ace625afead973ad8c0769161886c0eef8e6bb4ba88d03f6b8694c0b855e03",
         intel: "4ec5d3767d62945a018fb0a6ec1a71abe1d4d0f34f19237b10d24949faead6b5"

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
