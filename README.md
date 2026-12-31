# suryanshp1 Homebrew Tap

Official personal [Homebrew](https://brew.sh) tap for macOS desktop apps published by [@suryanshp1](https://github.com/suryanshp1).

## Casks

| Cask | Description | Min macOS | Architecture | Source |
| :--- | :--- | :--- | :--- | :--- |
| `slipstream` | Native Apple Silicon BitTorrent client with Zero-Leak Smart VPN Sentinel | macOS 13.0+ (Ventura) | `arm64` | [SlipStream-app](https://github.com/suryanshp1/SlipStream-app) |
| `diskforge` | APFS-aware storage analyser and developer cache reclaimer | macOS 14.0+ (Sonoma) | `arm64` | [DiskForge-app](https://github.com/suryanshp1/DiskForge-app) |
| `lumen` | GPLv3 HDR macOS video player built with Rust, Tauri v2, and libmpv | macOS 14.0+ (Sonoma) | `arm64` | [Lumen-Player-app](https://github.com/suryanshp1/Lumen-Player-app) |
| `kestrel` | Native macOS browser with adblock-rust shields and CaMeL agent security | macOS 15.4+ (Sequoia) | `arm64` | [Kestrel](https://github.com/suryanshp1/Kestrel) |
| `slatelink` | Zero-cloud local Mac display, trackpad, stylus, and macro deck companion | macOS 14.0+ (Sonoma) | `arm64` | [SlateLink](https://github.com/suryanshp1/SlateLink) |

```bash
brew tap suryanshp1/tap
```

---

## Slipstream

- **Website:** [suryanshp1.github.io/SlipStream-web](https://suryanshp1.github.io/SlipStream-web)
- **App Repository:** [suryanshp1/SlipStream-app](https://github.com/suryanshp1/SlipStream-app)
- **Requirements:** macOS 13.0+ (Ventura or later) on Apple Silicon (`arm64`)

### Install

```bash
brew install --cask suryanshp1/tap/slipstream
```

This installs `Slipstream.app` into `/Applications` and links `slipstream-cli` as `slipstream` in your Homebrew `bin` directory.

### First-Launch Gatekeeper Notice

Slipstream releases are currently **ad-hoc signed** (not notarized with a paid Apple Developer ID). Because modern Homebrew removes `--no-quarantine` and preserves macOS download quarantine attributes, macOS Gatekeeper may block the first launch.

- **Terminal:**
  ```bash
  xattr -cr /Applications/Slipstream.app
  ```
- **System Settings (GUI):** Open **Slipstream** once, click **Done**, then go to **System Settings → Privacy & Security → Security → Open Anyway**.

### CLI & Automation

After clearing quarantine, the `slipstream` command is available on your `PATH`:

```bash
slipstream --help
slipstream status
slipstream vpn
```

To launch the daemon strictly headless in the macOS Menu Bar (zero `WKWebView`):

```bash
/Applications/Slipstream.app/Contents/MacOS/slipstream --headless
```

### Upgrade & Uninstall

```bash
# Upgrade to the latest release
brew update && brew upgrade --cask slipstream

# Uninstall the app and CLI symlink
brew uninstall --cask slipstream

# Uninstall and remove application support, caches, preferences, and saved state
brew uninstall --cask --zap slipstream
```

---

## DiskForge

- **Website:** [diskforge-web.pages.dev](https://diskforge-web.pages.dev)
- **App Repository:** [suryanshp1/DiskForge-app](https://github.com/suryanshp1/DiskForge-app)
- **Requirements:** macOS 14.0+ (Sonoma or later) on Apple Silicon (`arm64`)

### Install

```bash
brew install --cask suryanshp1/tap/diskforge
```

### First-Launch Gatekeeper Notice

DiskForge `v1.0.0` releases are currently **ad-hoc signed** (not notarized with a paid Apple Developer ID). If macOS Gatekeeper blocks the first launch:

```bash
xattr -cr /Applications/DiskForge.app
```

### Full Disk Access (Important)

DiskForge works best with **Full Disk Access** enabled:

`System Settings → Privacy & Security → Full Disk Access → DiskForge`

Because ad-hoc signed builds change code identity on every build, macOS **revokes Full Disk Access on every upgrade**. Re-enable it in System Settings after running `brew upgrade --cask diskforge`.

### Upgrade & Uninstall

```bash
# Upgrade to the latest release
brew update && brew upgrade --cask diskforge

# Uninstall the app
brew uninstall --cask diskforge

# Uninstall and remove history.db, application support, caches, preferences, saved state, and WebKit data
brew uninstall --cask --zap diskforge
```

---

## Lumen Player

- **Website:** [lumen-player-web.pages.dev](https://lumen-player-web.pages.dev)
- **App Repository:** [suryanshp1/Lumen-Player-app](https://github.com/suryanshp1/Lumen-Player-app)
- **Requirements:** macOS 14.0+ (Sonoma or later) on Apple Silicon (`arm64`)

### Install

```bash
brew install --cask suryanshp1/tap/lumen
```

### First-Launch Gatekeeper Notice

Lumen Player `v1.0.0` releases are currently **ad-hoc signed** (not notarized with a paid Apple Developer ID). If macOS Gatekeeper blocks the first launch:

```bash
xattr -cr "/Applications/Lumen Player.app"
```

### Local Network Privacy (macOS 15+)

On macOS 15+, allow **Local Network** access when prompted to use LAN casting, SSDP discovery, and the QR mobile remote control.

### Upgrade & Uninstall

```bash
# Upgrade to the latest release
brew update && brew upgrade --cask lumen

# Uninstall the app
brew uninstall --cask lumen

# Uninstall and remove lumen.db, application support, caches, preferences, saved state, and WebKit data
brew uninstall --cask --zap lumen
```

---

## Kestrel

- **Website:** [kestrel-web.pages.dev](https://kestrel-web.pages.dev)
- **App Repository:** [suryanshp1/Kestrel](https://github.com/suryanshp1/Kestrel)
- **Requirements:** macOS 15.4+ (Sequoia or later) on Apple Silicon (`arm64`)

### Install

```bash
brew install --cask suryanshp1/tap/kestrel
```

This installs `Kestrel.app` into `/Applications` and links the `kestrel` CLI on your Homebrew `bin` directory.

### First-Launch Gatekeeper Notice

Kestrel `v0.1.0` releases are currently **ad-hoc signed** (not notarized with a paid Apple Developer ID). If macOS Gatekeeper blocks the first launch:

```bash
xattr -cr /Applications/Kestrel.app
```

### Passkeys / WebAuthn

Native macOS Passkeys require Apple's managed browser entitlement and are disabled in ad-hoc builds; use Kestrel's Keychain autofill or encrypted password vault.

### Upgrade & Uninstall

```bash
# Upgrade to the latest release
brew update && brew upgrade --cask kestrel

# Uninstall the app and CLI symlink
brew uninstall --cask kestrel

# Uninstall and remove application support, caches, preferences, saved state, and WebKit data
brew uninstall --cask --zap kestrel
```

---

## SlateLink

- **Website:** [slatelink-web.pages.dev](https://slatelink-web.pages.dev)
- **App Repository:** [suryanshp1/SlateLink](https://github.com/suryanshp1/SlateLink)
- **Requirements:** macOS 14.0+ (Sonoma or later) on Apple Silicon (`arm64`); macOS 14.2+ recommended for Core Audio Process Tap

### Install

```bash
brew install --cask suryanshp1/tap/slatelink
```

This installs `SlateLink.app` into `/Applications` and links `slatelink-cli` as `slatelink` in your Homebrew `bin` directory.

### First-Launch Gatekeeper Notice

SlateLink `v0.1.0` releases are currently **ad-hoc signed** (not notarized with a paid Apple Developer ID). If macOS Gatekeeper blocks the first launch:

```bash
xattr -cr /Applications/SlateLink.app
```

### Permissions

Grant **Screen Recording** and **Accessibility** permissions in **System Settings → Privacy & Security** for display capture and touch/trackpad/stylus input injection. Because ad-hoc builds change code identity across upgrades, you may need to re-enable those permissions after running `brew upgrade --cask slatelink`. macOS 14.2+ is recommended for driverless Core Audio Process Tap streaming.

### CLI & Automation

After clearing quarantine, the `slatelink` command is available on your `PATH`:

```bash
slatelink --help
slatelink --usb-only --port 8420
```

### Upgrade & Uninstall

```bash
# Upgrade to the latest release
brew update && brew upgrade --cask slatelink

# Uninstall the app and CLI symlink
brew uninstall --cask slatelink

# Uninstall and remove application support, caches, preferences, and saved state
brew uninstall --cask --zap slatelink
```

---

## Release Automation

- `Casks/slipstream.rb` is automatically updated by the [SlipStream-app release workflow](https://github.com/suryanshp1/SlipStream-app/blob/main/.github/workflows/release-macos.yml) whenever a `v*` tag is published.
- `Casks/diskforge.rb` is automatically updated by the [DiskForge-app release workflow](https://github.com/suryanshp1/DiskForge-app/blob/main/.github/workflows/release-macos.yml) whenever a `v*` tag is published.
- `Casks/lumen.rb` is automatically updated by the [Lumen-Player-app release workflow](https://github.com/suryanshp1/Lumen-Player-app/blob/main/.github/workflows/release-macos.yml) whenever a `v*` tag is published.
- `Casks/kestrel.rb` is automatically updated by the [Kestrel release workflow](https://github.com/suryanshp1/Kestrel/blob/main/.github/workflows/release.yml) whenever a `v*.*.*` tag is published.
- `Casks/slatelink.rb` is automatically updated by the [SlateLink release workflow](https://github.com/suryanshp1/SlateLink/blob/main/.github/workflows/release.yml) whenever a `v*.*.*` tag is published.

All five workflows use the `HOMEBREW_TAP_TOKEN` repository secret and retry on concurrent pushes.
