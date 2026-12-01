cask "puff-island" do
  version "0.52"
  sha256 "4b9f189d8750cf516f25162b18b5798022493833e209efdc2244efbee74c69ea"

  url "https://github.com/dmytromelinevskyi/Puff-releases/releases/download/v#{version}/Puff-#{version}.zip"
  name "Puff Island"
  desc "Pixel pet living in an island at the notch"
  homepage "https://dmytromelinevskyi.github.io/puff-island-site/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Puff updates itself.
  auto_updates true
  depends_on macos: :sonoma

  app "Puff.app"

  uninstall quit: "app.puff.focuspet"

  zap trash: [
    "~/Library/Application Support/Puff",
    "~/Library/Caches/app.puff.focuspet",
    "~/Library/Caches/Puff",
    "~/Library/HTTPStorages/app.puff.focuspet",
    "~/Library/HTTPStorages/app.puff.focuspet.binarycookies",
    "~/Library/HTTPStorages/Puff",
    "~/Library/HTTPStorages/Puff.binarycookies",
    "~/Library/Preferences/app.puff.focuspet.plist",
  ]
end
