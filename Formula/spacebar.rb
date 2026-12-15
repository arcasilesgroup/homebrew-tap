class Spacebar < Formula
  desc "Native Quick Look previews for code and Markdown"
  homepage "https://github.com/arcasilesgroup/spacebar"
  url "https://github.com/arcasilesgroup/spacebar/releases/download/v0.1.0/Spacebar-0.1.0.zip"
  sha256 "605081b71a59b4f472a46242777da56126c25fa289cdeb0dbd0f7688be4e1a69"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :sequoia

  def install
    # The release zip's only top-level entry is Spacebar.app, so Homebrew stages
    # the formula inside the app bundle itself and puts its staging home there.
    # Assemble the bundle under prefix from the real contents only.
    app = prefix/"Spacebar.app"
    app.mkpath
    contents = buildpath.children.reject { |child| child.basename.to_s == ".brew_home" }
    app.install contents
  end

  def caveats
    <<~EOS
      Spacebar.app is installed at:
        #{opt_prefix}/Spacebar.app

      Open it once so macOS registers the Quick Look extension it embeds:
        open "#{opt_prefix}/Spacebar.app"

      The onboarding window shows whether the extension is active, switched off or covered by
      another previewer such as QLMarkdown, with the step that fixes it. If needed, turn the
      extension on under System Settings > General > Login Items & Extensions > Quick Look.

      This app is installed by a Homebrew formula, not a cask, so the download is not marked
      with the com.apple.quarantine attribute and Gatekeeper does not show the "unverified
      developer" warning. The build is signed ad hoc and not notarized.

      Upgrade Spacebar with:
        brew upgrade spacebar
    EOS
  end

  test do
    assert_path_exists prefix/"Spacebar.app/Contents/MacOS/Spacebar"
    assert_path_exists prefix/"Spacebar.app/Contents/PlugIns/SpacebarPreview.appex/Contents/Info.plist"
  end
end
