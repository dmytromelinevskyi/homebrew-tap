cask "fluff-and-scruff" do
  version "1.3.14"
  sha256 "b3cf03e7c9a748c644876b60a538ab80dbaec6717c0b8a41ba671d1d3904211f"

  url "https://github.com/dmytromelinevskyi/fluff-and-scruff-releases/releases/download/v#{version}/Fluff-and-Scruff-#{version}.zip"
  name "Fluff & Scruff"
  desc "Pixel pet living in an island at the notch"
  homepage "https://dmytromelinevskyi.github.io/fluff-and-scruff/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # It updates itself.
  auto_updates true
  depends_on macos: :sonoma

  app "Fluff & Scruff.app"

  uninstall quit: "app.fluffandscruff.mac"

  zap trash: [
    "~/Library/Application Support/Fluff & Scruff",
    "~/Library/Caches/app.fluffandscruff.mac",
    "~/Library/Caches/Fluff & Scruff",
    "~/Library/HTTPStorages/app.fluffandscruff.mac",
    "~/Library/HTTPStorages/app.fluffandscruff.mac.binarycookies",
    "~/Library/HTTPStorages/Fluff & Scruff",
    "~/Library/HTTPStorages/Fluff & Scruff.binarycookies",
    "~/Library/Preferences/app.fluffandscruff.mac.plist",
  ]
end
