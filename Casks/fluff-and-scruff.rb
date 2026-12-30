cask "fluff-and-scruff" do
  version "1.3.18"
  sha256 "f874ad24ea36ac1a1941f682d24f7f377f7249ddfed6801536d41d4d94e59606"

  url "https://github.com/dmytromelinevskyi/fluff-and-scruff-releases/releases/download/v#{version}/Fluff-and-Scruff-#{version}.zip"
  name "Fluff & Scruff"
  desc "Pixel pet living in an island at the notch"
  homepage "https://fluffandscruff.app/"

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
