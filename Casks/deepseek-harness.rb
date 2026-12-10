cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.35.3"
  sha256 arm:   "ea92276d3a5d2c6bb6fb6b4d5ebc60492858a5f600ad35c77c7793ac8bfb12d6",
         intel: "044a94cb87109327daf19bb582557e2733c4dbb0ef2088578643783beefe48d0"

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
