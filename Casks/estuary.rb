cask "estuary" do
  version "0.1.9"
  sha256 "aa4b16ea831d12dbbd92294b25657ab8d3cc816ae8c97299e61be20c7bb6b687"

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/estuary-#{version}/Estuary.tar.xz"
  name "Estuary"
  desc "Fast player for the films, shows and music on your Plex servers"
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
