cask "slatelink" do
  version "0.1.0"
  sha256 "18e862bb0ad2fdf8b2fcd3818517ef70bbff952bbfbd88d43721fa4a49d3a638"

  url "https://github.com/suryanshp1/SlateLink/releases/download/v#{version}/SlateLink-#{version}-arm64.dmg"
  name "SlateLink"
  desc "Zero-cloud local display, trackpad, stylus, and macro deck companion"
  homepage "https://slatelink-web.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SlateLink.app"
  binary "#{appdir}/SlateLink.app/Contents/MacOS/slatelink-cli", target: "slatelink"

  uninstall quit: "com.slatelink.app"

  zap trash: [
    "~/Library/Application Support/SlateLink",
    "~/Library/Caches/com.slatelink.app",
    "~/Library/Preferences/com.slatelink.app.plist",
    "~/Library/Saved Application State/com.slatelink.app.savedState",
  ]

  caveats <<~EOS
    SlateLink requires macOS 14.0+ (Sonoma) on Apple Silicon (arm64).
    macOS 14.2+ is recommended for driverless Core Audio Process Tap streaming.

    SlateLink is currently ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks #{token} on first launch, run:
      xattr -cr #{appdir}/SlateLink.app

    Grant Screen Recording and Accessibility permissions in System Settings
    for display capture and touch/trackpad/stylus input injection.
    Because ad-hoc builds change code identity across upgrades, you may need
    to re-enable those permissions after `brew upgrade --cask slatelink`.
  EOS
end
