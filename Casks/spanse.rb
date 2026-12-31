cask "spanse" do
  version "0.3.0"
  sha256 "ba723a052a672971af8a2457cf9dae236c5fb2bf7d3ec08a28dad47d28b79e85"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/spanse-#{version}/spanse.tar.xz"
  name "spanse"
  desc "Expands and makes zip, tar, zst, xz, gz, br and lzma archives"
  homepage "https://github.com/chuckmcgut/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "spanse.app"
  binary "#{appdir}/spanse.app/Contents/Resources/bin/spanse"
  service "Compress with spanse.workflow"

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

    To make archives, right-click files or folders in Finder and choose Quick Actions >
    Compress with spanse. If it isn't there, switch it on under Quick Actions > Customize.
  EOS
end
