cask "offlinestatements" do
  version "1.0.2"
  sha256 "b9464fc7c6ea91cf8ff94dd9e1bdb29bacd5c11ce7088b231f6d1ed69971be9d"

  url "https://offlinestatements.app/api/download"
  name "OfflineStatements"
  desc "Convert bank statement PDFs and receipts into verified Excel, CSV, and QuickBooks files offline"
  homepage "https://offlinestatements.app/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "OfflineStatements.app"

  zap trash: [
    "~/Library/Application Support/OfflineStatements",
    "~/Library/Caches/app.offlinestatements.mac",
    "~/Library/Preferences/app.offlinestatements.mac.plist",
    "~/Library/Saved Application State/app.offlinestatements.mac.savedState",
  ]
end
