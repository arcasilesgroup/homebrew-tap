class Spacebar < Formula
  desc "Native Quick Look previews for code and Markdown"
  homepage "https://github.com/arcasilesgroup/spacebar"
  url "https://github.com/arcasilesgroup/spacebar/releases/download/v0.1.1/Spacebar-0.1.1.zip"
  sha256 "705bae8c8292a73347d53753884239b54e2db88f85a28665123606aa68dcabc8"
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
    assert_path_exists prefix/"Spacebar.app/Contents/Resources/AppIcon.icns"
    assert_path_exists prefix/"Spacebar.app/Contents/Resources/Assets.car"

    info_plist = prefix/"Spacebar.app/Contents/Info.plist"
    assert_equal "AppIcon", shell_output("/usr/bin/plutil -extract CFBundleIconName raw #{info_plist}").strip
  end
end
