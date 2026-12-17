cask "fluff-and-scruff" do
  version "1.3.1"
  sha256 "acb9206a2b769ab19fa5ce2684e98d9cd531d7a8df114202d24f85cc537e9aaa"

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
