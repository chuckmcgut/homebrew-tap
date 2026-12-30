cask "peek" do
  version "0.4.3"
  sha256 "dcdadfa221f0fc808002a0f11c6ae5d7621c9bcd5787e02869676bc32c1b0ce6"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/peek-#{version}/Peek.zip"
  name "Peek"
  desc "Fast image viewer for photos, camera raws and FITS"
  homepage "https://github.com/chuckmcgut/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Peek.app"
  binary "#{appdir}/Peek.app/Contents/Resources/bin/peek"

  zap trash: "~/Library/Preferences/local.peek.viewer.plist"

  caveats <<~EOS
    Peek is not signed by Apple, so macOS blocks the app and the peek command
    until you run this once:
      xattr -dr com.apple.quarantine #{appdir}/Peek.app
  EOS
end
