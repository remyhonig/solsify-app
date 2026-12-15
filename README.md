# Solsify releases

This repository contains public desktop releases of Solsify. The source repository is private.

## Install with Homebrew (macOS Apple Silicon)

```sh
brew tap remyhonig/solsify-app https://github.com/remyhonig/solsify-app.git
brew trust --cask remyhonig/solsify-app/solsify
brew install --cask remyhonig/solsify-app/solsify
```

To update after a new cask is published:

```sh
brew update && brew upgrade --cask remyhonig/solsify-app/solsify
```

Trust the cask only after reviewing this repository and its release. This tap may deliver prerelease builds; review the [release notes](https://github.com/remyhonig/solsify-app/releases) before upgrading. Installing or upgrading the app does not change your music library, app data, or slskd configuration. If you previously installed `Solsify.app` manually, remove or move that copy yourself to avoid launching the wrong one; do not delete your app data. Homebrew does not bypass Gatekeeper. These builds are ad-hoc signed but not Apple notarized, so macOS may block the app or say it is “damaged” without offering **Open Anyway**.

If macOS blocks the Homebrew-installed app, first inspect the cask's pinned checksum and the release you chose to trust. Try **Open Anyway** in System Settings → Privacy & Security. If macOS only says “damaged,” and you knowingly choose to bypass Gatekeeper for this one installation, verify the installed bundle before removing its quarantine attribute yourself:

```sh
codesign --verify --deep --strict /Applications/Solsify.app &&
  xattr -dr com.apple.quarantine /Applications/Solsify.app
```

This is a user-initiated security exception, not part of the cask. Replace `/Applications/Solsify.app` if you chose a different Homebrew app directory. Repeat the decision after an upgrade if macOS blocks the new bundle; do not disable Gatekeeper system-wide.

## Manual ZIP download

Download the latest macOS Apple Silicon build from [Releases](https://github.com/remyhonig/solsify-app/releases). Download both `Solsify-macos-arm64.zip` and `SHA256SUMS` into the same folder.

For a release you trust, run this in Terminal from the folder containing both downloads. It extracts into a new folder, verifies both the ZIP and app, and stops without removing quarantine if either check fails:

```sh
(
  set -e
  shasum -a 256 -c SHA256SUMS
  extracted=$(mktemp -d ./solsify-verified.XXXXXX)
  ditto -x -k Solsify-macos-arm64.zip "$extracted"
  codesign --verify --deep --strict "$extracted/Solsify.app"
  xattr -dr com.apple.quarantine "$extracted/Solsify.app"
  open "$extracted/Solsify.app"
  printf 'App location: %s\n' "$extracted/Solsify.app"
)
```

Remove or move older copies of `Solsify.app` yourself so you do not open the broken v0.1.0 build by mistake. The command above removes quarantine only from the verified, extracted app you explicitly chose to open; this bypasses Gatekeeper for that app, so do it only if you trust this release. Do not disable Gatekeeper system-wide.

The application needs a local music library. Soulseek integration requires a separately configured slskd daemon and account; installing the application does not start or configure either one.
