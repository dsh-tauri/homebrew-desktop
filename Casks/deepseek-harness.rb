cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.34.2"
  sha256 arm:   "1e8d9af54e1646fe327c6560abdf30dc39a035d1e80665ce9d87a1fd4e26c856",
         intel: "e2e34b19af9b0f31cb55e79a94760098e48bb5d662441fbcb58498064cfb0532"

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
