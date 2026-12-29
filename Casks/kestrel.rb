cask "kestrel" do
  version "0.1.0"
  sha256 "4cb6b99c4e51d09b3da208a69562c092e519ec39ae7b891d66e11b59649bdae8"

  url "https://github.com/suryanshp1/Kestrel/releases/download/v#{version}/Kestrel-#{version}-arm64.dmg"
  name "Kestrel"
  desc "Native browser with adblock-rust shields and CaMeL agent security"
  homepage "https://kestrel-web.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Kestrel.app"
  binary "#{appdir}/Kestrel.app/Contents/MacOS/kestrel"

  uninstall quit: "dev.kestrel.browser"

  zap trash: [
    "~/Library/Application Support/Kestrel",
    "~/Library/Caches/dev.kestrel.browser",
    "~/Library/Preferences/dev.kestrel.browser.plist",
    "~/Library/Saved Application State/dev.kestrel.browser.savedState",
    "~/Library/WebKit/dev.kestrel.browser",
  ]

  caveats <<~EOS
    Kestrel requires macOS 15.4+ (Sequoia) on Apple Silicon (arm64).

    Kestrel is currently ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks #{token} on first launch, run:
      xattr -cr #{appdir}/Kestrel.app

    Native macOS Passkeys (WebAuthn) require Apple's provisioned browser entitlement
    and are disabled in ad-hoc builds; use Kestrel's Keychain autofill or password vault.
  EOS
end
