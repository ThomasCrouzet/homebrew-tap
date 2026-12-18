# Homebrew cask template for ThomasCrouzet/homebrew-tap.
#
# The update-homebrew-tap job of .github/workflows/desktop.yml fills in the
# version and the checksum and writes the result to Casks/deckmark.rb in the
# tap repository. Do not edit the cask in the tap repository by hand.
#
# The stable v<version> release carries the source and the installers. The cask
# reads the disk image from that release, and livecheck follows the stable v
# tags only.
cask "deckmark" do
  version "3.1.0"
  sha256 "e53e1d92b271970e1bab92542561d2bf61f84da82b2f8e84a05df35a25eed6c4"

  url "https://github.com/ThomasCrouzet/deckmark/releases/download/v#{version}/DeckMark_#{version}_macOS_Apple-Silicon.dmg"
  name "DeckMark"
  desc "Local-first Markdown workspace for notes and slide decks"
  homepage "https://www.deckmark.dev/"

  livecheck do
    url "https://github.com/ThomasCrouzet/deckmark/releases"
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        match[1] if match
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DeckMark.app"

  zap trash: [
    "~/Library/Application Support/io.github.thomascrouzet.deckmark",
    "~/Library/Caches/io.github.thomascrouzet.deckmark",
    "~/Library/Preferences/io.github.thomascrouzet.deckmark.plist",
    "~/Library/Saved Application State/io.github.thomascrouzet.deckmark.savedState",
    "~/Library/WebKit/io.github.thomascrouzet.deckmark",
  ]
end
