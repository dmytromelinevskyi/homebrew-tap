cask "fluff-and-scruff" do
  version "1.3.9"
  sha256 "e8abced14c87a0b02bdec5eccfb38d4a42b64316a1a4c30cde8330dd107e1b6d"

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
