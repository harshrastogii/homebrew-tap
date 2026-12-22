cask "velic" do
  arch arm: "aarch64", intel: "x64"

  # Always the newest release. Velic updates itself after it's installed,
  # so Homebrew doesn't need to track versions.
  version :latest
  sha256 :no_check

  url "https://github.com/harshrastogii/velic/releases/latest/download/Velic_mac_#{arch}.dmg",
      verified: "github.com/harshrastogii/velic/"
  name "Velic"
  desc "Video and music player"
  homepage "https://github.com/harshrastogii/velic"

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Velic.app"

  zap trash: [
    "~/Library/Application Support/Velic",
    "~/Library/Caches/Velic",
    "~/Library/Saved Application State/io.github.harshrastogii.velic.savedState",
  ]

  caveats <<~EOS
    Velic isn't notarised by Apple yet. If macOS says it can't check the app
    the first time you open it, go to System Settings → Privacy & Security and
    click Open Anyway. You only need to do this once.
  EOS
end
