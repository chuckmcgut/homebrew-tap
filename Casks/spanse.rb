cask "spanse" do
  version "0.1.0"
  sha256 "bc2059b95b28126e1fbd6629831514bb493d0fc4af59029cbfaa284b32818c1e"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/spanse-#{version}/spanse.zip"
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
