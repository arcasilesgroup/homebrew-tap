# frozen_string_literal: true

cask "spacebar" do
  version "0.1.1"
  sha256 "705bae8c8292a73347d53753884239b54e2db88f85a28665123606aa68dcabc8"

  url "https://github.com/arcasilesgroup/spacebar/releases/download/v#{version}/Spacebar-#{version}.zip"
  name "Arcasiles Spacebar"
  desc "Native Quick Look previews for code and Markdown"
  homepage "https://github.com/arcasilesgroup/spacebar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Spacebar.app"

  postflight_steps do
    # The app is ad hoc signed and not notarized: remove the download's quarantine attribute
    # so it opens with no Gatekeeper prompt, as the formula did.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Spacebar.app"]
  end

  caveats <<~EOS
    Spacebar.app is installed at:
      #{appdir}/Spacebar.app

    Open it once so macOS registers the Quick Look extension it embeds:
      open "#{appdir}/Spacebar.app"

    The onboarding window shows whether the extension is active, switched off or covered by
    another previewer such as QLMarkdown, with the step that fixes it. If needed, turn the
    extension on under System Settings > General > Login Items & Extensions > Quick Look.

    This build is signed ad hoc and not notarized; the cask removes the download's quarantine
    attribute so Gatekeeper shows no warning.

    Upgrade Spacebar with:
      brew upgrade --cask spacebar
  EOS
end
