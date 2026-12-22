cask "saymoth" do
  arch arm: "aarch64", intel: "x64"

  # Always the newest release. Saymoth updates itself after it's installed,
  # so Homebrew doesn't need to track versions.
  version :latest
  sha256 :no_check

  url "https://github.com/harshrastogii/saymoth/releases/latest/download/Saymoth_mac_#{arch}.dmg",
      verified: "github.com/harshrastogii/saymoth/"
  name "Saymoth"
  desc "Speech-to-text with the provider you choose"
  homepage "https://github.com/harshrastogii/saymoth"

  auto_updates true

  app "Saymoth.app"

  zap trash: [
    "~/Library/Application Support/com.saymoth.desktop",
    "~/Library/Caches/com.saymoth.desktop",
    "~/Library/Saved Application State/com.saymoth.desktop.savedState",
    "~/Library/WebKit/com.saymoth.desktop",
  ]

  caveats <<~EOS
    Saymoth isn't notarised by Apple yet. If macOS says it can't check the app
    the first time you open it, go to System Settings → Privacy & Security and
    click Open Anyway. You only need to do this once.
  EOS
end
