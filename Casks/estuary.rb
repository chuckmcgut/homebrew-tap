cask "estuary" do
  version "0.1.6"
  sha256 "6ba387cc5a44acb01973106789bdbcca58959ba9f804cdae6d8085265dccd4fa"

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
