cask "peek" do
  version "0.5.1"
  sha256 "1ebda860028c8a7bba011e3439d43b85639b4cf59d51c2374d879c5b3bc383f3"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/peek-#{version}/Peek.tar.xz"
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
    until you run this. Run it again after every update:
      xattr -dr com.apple.quarantine #{appdir}/Peek.app
  EOS
end
