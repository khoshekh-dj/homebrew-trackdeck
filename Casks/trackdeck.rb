cask "trackdeck" do
  version "1.3.8"

  # The Apple Silicon build needs macOS 15. Intel Macs, and Apple Silicon Macs
  # on older macOS (under Rosetta 2), get the Intel build for macOS 12 and newer.
  on_sonoma :or_older do
    sha256 "095c51b12af508b73e780208818acd42b52061a943f885ec26a4ccf6589e1f5e"

    url "https://github.com/khoshekh-dj/trackdeck/releases/download/trackdeck-v#{version}/TrackDeck-#{version}-macOS12-Intel.dmg",
        verified: "github.com/khoshekh-dj/trackdeck/"
  end
  on_sequoia :or_newer do
    on_arm do
      sha256 "116fe9732c3fe55111826d0629db01ca10d6f1273dda28e96407dea77e1866eb"

      url "https://github.com/khoshekh-dj/trackdeck/releases/download/trackdeck-v#{version}/TrackDeck-#{version}-macOS-AppleSilicon.dmg",
          verified: "github.com/khoshekh-dj/trackdeck/"
    end
    on_intel do
      sha256 "095c51b12af508b73e780208818acd42b52061a943f885ec26a4ccf6589e1f5e"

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
