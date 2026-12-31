cask "estuary" do
  version "0.1.1"
  sha256 "1cecb84a0313c7c1d8eae96272d30788152bf699863a5907a5730f05327b2479"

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
