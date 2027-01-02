cask "spanse" do
  version "0.4.5"
  sha256 "4942cbee63606272e10d609f2f2a66f6e16a6054d00025d09a8658db81f04615"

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
    "~/Library/Containers/local.spanse.archiver.finder",
    "~/Library/Preferences/local.spanse.archiver.plist",
  ]

  caveats <<~EOS
    spanse is not signed by Apple, so macOS blocks the app and the spanse command
    until you run this, also after an upgrade:
      xattr -dr com.apple.quarantine #{appdir}/spanse.app

    To open archives with a double-click, select one in Finder, choose File > Get Info,
    pick spanse under "Open with", and click Change All. Once for each kind of archive.

    To make archives, right-click files or folders in Finder and choose Compress with
    spanse. Switch that on once, after the line above:
      open #{appdir}/spanse.app
      pluginkit -e use -i local.spanse.archiver.finder
    After an upgrade it comes back when you open spanse. It is also under Quick Actions,
    and if it isn't there, under Quick Actions > Customize.
  EOS
end
