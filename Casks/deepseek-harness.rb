cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.39.2"
  sha256 arm:   "71487fdfdcdd9b9a824ed81722bb296e5c4e3576223195abe00a8800e55c37b1",
         intel: "c1285721ba1b7b008e3940f6b732e8b521b44fd364cb87e3fa2f0bcd8981ce2d"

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
