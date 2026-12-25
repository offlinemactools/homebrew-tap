cask "offlinestatements" do
  version "1.0.1"
  sha256 "7962118592fa4b144b84d6963bd178c9f454ed5ed5429194bd8f05b3965bd332"

  url "https://offlinestatements.app/api/download"
  name "OfflineStatements"
  desc "Convert bank statement PDFs and receipts into verified Excel, CSV, and QuickBooks files offline"
  homepage "https://offlinestatements.app/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "OfflineStatements.app"

  zap trash: [
    "~/Library/Application Support/OfflineStatements",
    "~/Library/Caches/app.offlinestatements.mac",
    "~/Library/Preferences/app.offlinestatements.mac.plist",
    "~/Library/Saved Application State/app.offlinestatements.mac.savedState",
  ]
end
