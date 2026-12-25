cask "offlinephotos" do
  version "1.1.0"
  sha256 "6107f839e193c5cec48345ed35e1a1875311d263da700fbd5d1efdd46774300f"

  url "https://offlinephotos.app/api/download?src=homebrew"
  name "OfflinePhotos"
  desc "Search Mac photo folders and external drives by face, pet, or text offline"
  homepage "https://offlinephotos.app/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "OfflinePhotos.app"

  zap trash: [
    "~/Library/Application Support/OfflinePhotos",
    "~/Library/Caches/app.offlinephotos.mac",
    "~/Library/Preferences/app.offlinephotos.mac.plist",
    "~/Library/Saved Application State/app.offlinephotos.mac.savedState",
  ]
end
