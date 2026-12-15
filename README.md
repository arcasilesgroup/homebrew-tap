# homebrew-tap

Homebrew tap for Arcasiles open-source tools.

## Spacebar

Native Quick Look previews for code and Markdown on macOS 15 or later.

```sh
brew install arcasilesgroup/tap/spacebar
```

The formula downloads `Spacebar-0.1.0.zip` from [Spacebar's GitHub
Releases](https://github.com/arcasilesgroup/spacebar/releases), checks its SHA-256 and
installs `Spacebar.app` (with its embedded Quick Look extension) into Homebrew's prefix,
for example `/opt/homebrew/opt/spacebar/Spacebar.app` on Apple silicon.

Because Spacebar is installed by a formula rather than a cask, the download is not marked
with the `com.apple.quarantine` attribute, so the ad-hoc signed app opens without the
Gatekeeper "unverified developer" warning.

### Activate the Quick Look extension once

Open the installed app once so macOS registers the Quick Look extension it embeds:

```sh
open "$(brew --prefix spacebar)/Spacebar.app"
```

The onboarding window shows whether the extension is active, switched off or covered by
another previewer such as QLMarkdown, with the step that fixes it. If needed, turn the
extension on under **System Settings › General › Login Items & Extensions › Quick Look**.
Then select a code or Markdown file in Finder and press Space.

### Upgrading

```sh
brew update
brew upgrade spacebar
```

The formula supports GitHub Releases only; updates arrive through `brew upgrade` until
Sparkle is added after Apple Developer enrollment.
