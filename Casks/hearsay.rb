cask "hearsay" do
  arch arm: "aarch64", intel: "x64"

  # Always the newest release. Hearsay updates itself after it's installed,
  # so Homebrew doesn't need to track versions.
  version :latest
  sha256 :no_check

  url "https://github.com/harshrastogii/hearsay/releases/latest/download/Hearsay_mac_#{arch}.dmg",
      verified: "github.com/harshrastogii/hearsay/"
  name "Hearsay"
  desc "Speech-to-text with the provider you choose"
  homepage "https://github.com/harshrastogii/hearsay"

  auto_updates true

  app "Hearsay.app"

  zap trash: [
    "~/Library/Application Support/com.hearsay.desktop",
    "~/Library/Caches/com.hearsay.desktop",
    "~/Library/Saved Application State/com.hearsay.desktop.savedState",
    "~/Library/WebKit/com.hearsay.desktop",
  ]

  caveats <<~EOS
    Hearsay isn't notarised by Apple yet. If macOS says it can't check the app
    the first time you open it, go to System Settings → Privacy & Security and
    click Open Anyway. You only need to do this once.
  EOS
end
