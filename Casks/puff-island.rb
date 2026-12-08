cask "puff-island" do
  version "0.62"
  sha256 "48a31b1e300960a2907a479dddf6e54b54c6dfd6cc6fbfabd3bc4c752c20491c"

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
