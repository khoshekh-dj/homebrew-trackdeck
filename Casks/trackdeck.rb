cask "trackdeck" do
  version "1.3.7"

  # The Apple Silicon build needs macOS 15. Intel Macs, and Apple Silicon Macs
  # on older macOS (under Rosetta 2), get the Intel build for macOS 12 and newer.
  on_sonoma :or_older do
    sha256 "d1d4ab58e883c9f713192378a25c2e1536942581dd57ddba27b5bf5491eac252"

    url "https://github.com/khoshekh-dj/trackdeck/releases/download/trackdeck-v#{version}/TrackDeck-#{version}-macOS12-Intel.dmg",
        verified: "github.com/khoshekh-dj/trackdeck/"
  end
  on_sequoia :or_newer do
    on_arm do
      sha256 "c0e89d5276b3ff85f8c12ebc9e39ecf2f75161a9348fc8a5de1052bcaa3e418d"

      url "https://github.com/khoshekh-dj/trackdeck/releases/download/trackdeck-v#{version}/TrackDeck-#{version}-macOS-AppleSilicon.dmg",
          verified: "github.com/khoshekh-dj/trackdeck/"
    end
    on_intel do
      sha256 "d1d4ab58e883c9f713192378a25c2e1536942581dd57ddba27b5bf5491eac252"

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
