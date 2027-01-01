cask "estuary" do
  os macos: "Estuary", linux: "estuary-linux-x86_64"

  version "0.1.10"
  sha256 arm:          "06d62d67eaab7f0cc2e0a9e5f2018e0d93ac72a80a0e2e1f47bb2cf4cb53565a",
         x86_64_linux: "c0b0a75c57ace2f9d6295e6319a15549ae52aca20d8df3adfa506df566f96b5b"

  on_macos do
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
  on_linux do
    depends_on arch: :x86_64

    binary "estuary-#{version}-linux-x86_64/estuary"
    artifact "estuary-#{version}-linux-x86_64/local.estuary.player.desktop",
             target: "#{Dir.home}/.local/share/applications/local.estuary.player.desktop"
    artifact "estuary-#{version}-linux-x86_64/local.estuary.player.svg",
             target: "#{Dir.home}/.local/share/icons/hicolor/scalable/apps/local.estuary.player.svg"

    preflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/scalable/apps", base: :home
      # Menus don't always know where Homebrew puts programs.
      inreplace "estuary-#{version}-linux-x86_64/local.estuary.player.desktop",
                "Exec=estuary", "Exec={{HOMEBREW_PREFIX}}/bin/estuary"
    end

    zap trash: [
      "~/.cache/estuary",
      "~/.config/estuary",
      "~/.local/state/estuary",
    ]
  end

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/estuary-#{version}/#{os}.tar.xz"
  name "Estuary"
  desc "Fast player for the films, shows and music on your Plex servers"
  homepage "https://github.com/chuckmcgut/homebrew-tap"
end
