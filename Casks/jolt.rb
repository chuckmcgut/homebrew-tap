cask "jolt" do
  version "0.4.0"
  sha256 "79b3276bc867205d6229b7c22541f24f567db10920e0c65ade79885217f5e157"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/jolt-#{version}/Jolt.zip"
  name "Jolt"
  desc "Fast video and music player"
  homepage "https://github.com/chuckmcgut/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Jolt.app"

  zap trash: "~/Library/Containers/local.jolt.player"

  caveats <<~EOS
    Jolt is not signed by Apple, so macOS blocks the app until you run this once:
      xattr -dr com.apple.quarantine #{appdir}/Jolt.app
  EOS
end
