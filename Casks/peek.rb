cask "peek" do
  version "0.5.0"
  sha256 "2c6026780114cf423170615043b4381435f14f48e1d6eda036862c3da9fb3f53"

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
