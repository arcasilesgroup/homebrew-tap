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
    # so it opens with no Gatekeeper prompt. Homebrew runs install steps in a sandbox where
    # pluginkit cannot reach the system extension registry, so opening the app once
    # registers the embedded Quick Look extension.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Spacebar.app"]
  end

  caveats <<~EOS
    Spacebar.app is installed at:
      #{appdir}/Spacebar.app

    The postflight removed the download's quarantine attribute so Gatekeeper shows no warning.
    Open the app once so macOS registers the embedded Quick Look extension and to see its
    onboarding window:
      open "#{appdir}/Spacebar.app"

    The onboarding window shows whether the extension is active, switched off or covered by
    another previewer such as QLMarkdown, with the step that fixes it. If needed, turn the
    extension on under System Settings > General > Login Items & Extensions > Quick Look.

    This build is signed ad hoc and not notarized.

    Spacebar is licensed under Apache-2.0:
      https://github.com/arcasilesgroup/spacebar/blob/main/LICENSE

    Upgrading from the old formula? Uninstall it first so only one copy of the app and one
    registered extension remain:
      brew uninstall spacebar

    Upgrade Spacebar with:
      brew upgrade --cask spacebar
  EOS
end
