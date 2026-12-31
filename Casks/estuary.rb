cask "estuary" do
  version "0.1.0"
  sha256 "c02e18d4323ce26b55fb0fe2ba356fb20a98505301f5c30e9b94058ee2b97018"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/estuary-#{version}/Estuary.zip"
  name "Estuary"
  desc "Fast player for the films and shows on your Plex servers"
  homepage "https://github.com/chuckmcgut/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Estuary.app"

  zap trash: "~/Library/Containers/local.estuary.player"

  caveats <<~EOS
    Estuary is not signed by Apple, so macOS blocks the app until you run this once:
      xattr -dr com.apple.quarantine #{appdir}/Estuary.app

    Allow it to find devices on your network when macOS asks. Otherwise it can't
    reach a Plex server in your home directly.
  EOS
end
