cask "deepseek-harness" do
  arch arm: "aarch64", intel: "x64"

  version "0.35.2"
  sha256 arm:   "c0552c1b2396c496c944ccc3dd6ff0ce0de96880f5e25a08ca4d8ae21f9077cd",
         intel: "a63a4a97a5ff9fbead8cdf5d0cff8eea9d5d900ab20dbf87be29a93665f646ba"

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
