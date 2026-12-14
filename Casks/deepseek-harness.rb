cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.37.3"
  sha256 arm:   "a173793b0856a4065e773938a4085be32ee6a3b25fae05299ad3669f7c403e99",
         intel: "9830b2c3b8674c45d752464d045c829d1e52595618f6c0955231f29743d37ad1"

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
