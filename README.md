# homebrew-tap

Homebrew tap for Arcasiles open-source tools.

## Spacebar

Native Quick Look previews for code and Markdown on macOS 15 or later.

```sh
brew install --cask arcasilesgroup/tap/spacebar
```

The cask downloads `Spacebar-0.1.1.zip` from [Spacebar's GitHub
Releases](https://github.com/arcasilesgroup/spacebar/releases), checks its SHA-256 and
installs `Spacebar.app` (with its embedded Quick Look extension) into `/Applications`.

Because Spacebar is ad hoc signed and not notarized, the cask's postflight removes the
download's `com.apple.quarantine` attribute so Gatekeeper shows no "unverified developer"
warning.

### Activate the Quick Look extension once

Open the installed app once so macOS registers the Quick Look extension it embeds:

```sh
open /Applications/Spacebar.app
```

The onboarding window shows whether the extension is active, switched off or covered by
another previewer such as QLMarkdown, with the step that fixes it. If needed, turn the
extension on under **System Settings › General › Login Items & Extensions › Quick Look**.
Then select a code or Markdown file in Finder and press Space.

### Upgrading

```sh
brew update
brew upgrade --cask spacebar
```

The cask supports GitHub Releases only; updates arrive through `brew upgrade --cask`
until Sparkle is added after Apple Developer enrollment.
