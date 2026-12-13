cask "trackdeck" do
  version "1.3.6"

  # The Apple Silicon build needs macOS 15. Intel Macs, and Apple Silicon Macs
  # on older macOS (under Rosetta 2), get the Intel build for macOS 12 and newer.
  on_sonoma :or_older do
    sha256 "e0cc3a2aa0244e988afa6cda0ee63e8ee2ccf6904daa2154bfe36f68b4d13890"

    url "https://github.com/khoshekh-dj/trackdeck/releases/download/trackdeck-v#{version}/TrackDeck-#{version}-macOS12-Intel.dmg",
        verified: "github.com/khoshekh-dj/trackdeck/"
  end
  on_sequoia :or_newer do
    on_arm do
      sha256 "099fea3fc86c44b1097cda1ddcc5eedc04755eb2ee7b80b85f4637a0e568b70a"

      url "https://github.com/khoshekh-dj/trackdeck/releases/download/trackdeck-v#{version}/TrackDeck-#{version}-macOS-AppleSilicon.dmg",
          verified: "github.com/khoshekh-dj/trackdeck/"
    end
    on_intel do
      sha256 "e0cc3a2aa0244e988afa6cda0ee63e8ee2ccf6904daa2154bfe36f68b4d13890"

      url "https://github.com/khoshekh-dj/trackdeck/releases/download/trackdeck-v#{version}/TrackDeck-#{version}-macOS12-Intel.dmg",
          verified: "github.com/khoshekh-dj/trackdeck/"
    end
  end

  name "TrackDeck"
  desc "Music player for previewing tracks, with BPM, key and loudness analysis"
  homepage "https://khoshekh-dj.github.io/trackdeck/"

  livecheck do
    url :url
    regex(/^trackdeck[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "TrackDeck.app"

  # TrackDeck isn't notarized: without this, macOS blocks the first launch
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/TrackDeck.app"],
        writable_paths: ["TrackDeck.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  zap trash: "~/Library/Application Support/TrackDeck"
end
