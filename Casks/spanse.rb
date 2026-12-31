cask "spanse" do
  version "0.2.0"
  sha256 "683b1fd4e130c0e6677d7ad498717a5a261c93e9471b191d95599f729c9fd2ec"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/spanse-#{version}/spanse.tar.xz"
  name "spanse"
  desc "Expands and makes zip, tar, zst, xz, gz, br and lzma archives"
  homepage "https://github.com/chuckmcgut/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "spanse.app"
  binary "#{appdir}/spanse.app/Contents/Resources/bin/spanse"

  zap trash: [
    "~/Library/Application Support/spanse",
    "~/Library/Preferences/local.spanse.archiver.plist",
  ]

  caveats <<~EOS
    spanse is not signed by Apple, so macOS blocks the app and the spanse command
    until you run this once:
      xattr -dr com.apple.quarantine #{appdir}/spanse.app

    To open archives with a double-click, select one in Finder, choose File > Get Info,
    pick spanse under "Open with", and click Change All. Once for each kind of archive.
  EOS
end
