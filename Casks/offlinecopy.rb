cask "offlinecopy" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "fe9efe6549b317b48c15ade249a30607136bae97a59f10703b3d8950d25863d5"

  url "https://github.com/offlinemactools/offlinecopy/releases/download/v#{version}/OfflineCopy-#{version}-#{arch}.dmg"
  name "OfflineCopy"
  desc "100% offline menu-bar app to copy text from screen or images and search clipboard history"
  homepage "https://offlinemactools.com/offlinecopy/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "OfflineCopy.app"

  zap trash: [
    "~/Library/Application Support/OfflineCopy",
    "~/Library/Preferences/com.offlinemactools.offlinecopy.plist",
  ]
end
