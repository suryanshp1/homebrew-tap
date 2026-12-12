# Homebrew Tap for Slipstream

Official personal [Homebrew](https://brew.sh) tap for **[Slipstream](https://suryanshp1.github.io/SlipStream-web)** — a native Apple Silicon BitTorrent client built with Rust, Tauri v2, and Svelte 5.

- **App Repository:** [suryanshp1/SlipStream-app](https://github.com/suryanshp1/SlipStream-app)
- **Requirements:** macOS 13.0+ (Ventura or later) on Apple Silicon (`arm64`)

## Install

```bash
brew tap suryanshp1/tap
brew install --cask slipstream
```

Or install directly in one command:

```bash
brew install --cask suryanshp1/tap/slipstream
```

This installs `Slipstream.app` into `/Applications` and links `slipstream-cli` as `slipstream` in your Homebrew `bin` directory.

## First-Launch Gatekeeper Notice

Slipstream releases are currently **ad-hoc signed** (not notarized with a paid Apple Developer ID). Because modern Homebrew removes `--no-quarantine` and preserves macOS download quarantine attributes, macOS Gatekeeper may block the first launch.

Use either option below after installing:

- **Terminal:**
  ```bash
  xattr -cr /Applications/Slipstream.app
  ```
- **System Settings (GUI):** Open **Slipstream** once, click **Done**, then go to **System Settings → Privacy & Security → Security → Open Anyway**.

## CLI & Automation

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

## Upgrade & Uninstall

```bash
# Upgrade to the latest release
brew update && brew upgrade --cask slipstream

# Uninstall the app and CLI symlink
brew uninstall --cask slipstream

# Uninstall and remove application support, caches, preferences, and saved state
brew uninstall --cask --zap slipstream
```

## Release Automation

`Casks/slipstream.rb` is automatically updated by the [SlipStream-app release workflow](https://github.com/suryanshp1/SlipStream-app/blob/main/.github/workflows/release-macos.yml) whenever a `v*` tag is published (using the `HOMEBREW_TAP_TOKEN` repository secret).
