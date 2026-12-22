cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.39.0"
  sha256 arm:   "b03211b4251a24af756f636db0da27fe479d0cae8c4a5086fff68cc56dc9f3ff",
         intel: "e2ddde55c143b0bf088088687c992f422c440b2c93c1ece86a2cd523cddce257"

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
