cask "quickcleanse" do
  version "1.0.0"
  sha256 "19356ae4ccb8d239fc09115f5fa30a18bdeeaf53e0bd70b9a07254f99f2c7cec"

  url "https://github.com/faalbane/quickcleanse/releases/download/v#{version}/QuickCleanse.dmg"
  name "QuickCleanse"
  desc "Disk cleaner that shows every item before moving it to the Trash"
  homepage "https://github.com/faalbane/quickcleanse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "QuickCleanse.app"

  uninstall quit: "co.nextuptechnologies.quickcleanse"

  zap trash: [
    "~/Library/Application Support/QuickCleanse",
    "~/Library/Caches/co.nextuptechnologies.quickcleanse",
    "~/Library/HTTPStorages/co.nextuptechnologies.quickcleanse",
    "~/Library/Preferences/co.nextuptechnologies.quickcleanse.plist",
    "~/Library/Saved Application State/co.nextuptechnologies.quickcleanse.savedState",
  ]
end
