# Homebrew tap

Small, fast apps for the Mac, written in Rust. Two of them are for Bluefin, too.

| App | What it does | Mac | Bluefin |
| --- | --- | --- | --- |
| **Estuary** | Plays the films, shows and music on your Plex servers. It can download them, too | yes | yes |
| **Jolt** | Plays video and music files. A video opens in a window with nothing but the picture, and music in one plain list | yes | yes |
| **Peek** | Shows pictures: JPEG, PNG, HEIC, TIFF, SVG, FITS and camera raws. It never changes them | yes | |
| **spanse** | Expands and makes archives: zip, tar, zst, xz, gz, br and lzma. Double-click one, and get a folder | yes | |

## Mac

You need a Mac with an Apple chip, macOS 12 or later, and [Homebrew](https://brew.sh). Take
the two lines of each app you want:

```sh
brew install --cask chuckmcgut/tap/estuary
xattr -dr com.apple.quarantine /Applications/Estuary.app

brew install --cask chuckmcgut/tap/jolt
xattr -dr com.apple.quarantine /Applications/Jolt.app

brew install --cask chuckmcgut/tap/peek
xattr -dr com.apple.quarantine /Applications/Peek.app

brew install --cask chuckmcgut/tap/spanse
xattr -dr com.apple.quarantine /Applications/spanse.app
```

The second line is needed because the apps aren't signed with a paid Apple Developer ID, and
macOS blocks such apps. Run it again after an update.

- **Estuary** asks whether it may find devices on your network. Allow it, or it can't reach a
  Plex server in your home directly.
- **Peek** also works in the terminal: `peek photo.jpg`
- **spanse** does, too: `spanse expand photos.tar.zst`, `spanse compress photos`. Homebrew says
  at the end how to open archives with a double-click, and how to get it into Finder's menu.

## Bluefin

Homebrew is there already. You need an Intel or AMD processor.

```sh
brew install --cask chuckmcgut/tap/estuary
brew install --cask chuckmcgut/tap/jolt
```

Then they are in the menu with your other apps. They are new on Linux, so expect some rough
edges. This should also work on other systems with Homebrew and a Wayland desktop.

For CachyOS, Pop!_OS, Ubuntu and Debian there are packages in
[linux-repo](https://github.com/chuckmcgut/linux-repo).

## Update and remove

```sh
brew update && brew upgrade --cask estuary
brew uninstall --cask estuary
```

`brew uninstall --zap --cask estuary` also removes its settings. What you have downloaded in
Estuary stays.
