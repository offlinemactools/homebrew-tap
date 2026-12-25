cask "offlinephotos" do
  version "1.0.0"
  sha256 "f5378629821df7383cf4d259f5172741512d658dbc167705942026aaa87eac7b"

  url "https://offlinephotos.app/api/download?src=homebrew"
  name "OfflinePhotos"
  desc "Search Mac photo folders and external drives by face, pet, or text offline"
  homepage "https://offlinephotos.app/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "OfflinePhotos.app"

  zap trash: [
    "~/Library/Application Support/OfflinePhotos",
    "~/Library/Caches/app.offlinephotos.mac",
    "~/Library/Preferences/app.offlinephotos.mac.plist",
    "~/Library/Saved Application State/app.offlinephotos.mac.savedState",
  ]
end
