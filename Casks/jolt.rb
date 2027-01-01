cask "jolt" do
  os macos: "Jolt", linux: "jolt-linux-x86_64"

  version "0.5.0"
  sha256 arm:          "c097a661a3451b743fcb8cdfe4367219e68d773495dfac823c592d8bfd2ada9b",
         x86_64_linux: "28da944cec49f7c0705eb29f51dc8ac921f91d6ea8792a65ad214915a920c58a"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :monterey

    app "Jolt.app"

    zap trash: "~/Library/Containers/local.jolt.player"

    caveats <<~EOS
      Jolt is not signed by Apple, so macOS blocks the app until you run this once:
        xattr -dr com.apple.quarantine #{appdir}/Jolt.app
    EOS
  end
  on_linux do
    depends_on arch: :x86_64

    binary "jolt-#{version}-linux-x86_64/jolt"
    artifact "jolt-#{version}-linux-x86_64/local.jolt.player.desktop",
             target: "#{Dir.home}/.local/share/applications/local.jolt.player.desktop"
    artifact "jolt-#{version}-linux-x86_64/local.jolt.player.svg",
             target: "#{Dir.home}/.local/share/icons/hicolor/scalable/apps/local.jolt.player.svg"

    preflight_steps do
      mkdir_p ".local/share/applications", base: :home
      mkdir_p ".local/share/icons/hicolor/scalable/apps", base: :home
      # Menus don't always know where Homebrew puts programs.
      inreplace "jolt-#{version}-linux-x86_64/local.jolt.player.desktop",
                "Exec=jolt", "Exec={{HOMEBREW_PREFIX}}/bin/jolt"
    end

    zap trash: "~/.config/jolt"
  end

  url "https://github.com/chuckmcgut/homebrew-tap/releases/download/jolt-#{version}/#{os}.tar.xz"
  name "Jolt"
  desc "Fast video and music player"
  homepage "https://github.com/chuckmcgut/homebrew-tap"
end
