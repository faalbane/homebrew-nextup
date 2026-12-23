cask "quickquota" do
  version "1.0.0"
  sha256 "1d8b6fd135263c51499920b075cfd2f3c447684141635ee9fc5725ed1cd9c656"

  url "https://github.com/faalbane/quickquota/releases/download/v#{version}/QuickQuota.dmg"
  name "QuickQuota"
  desc "Menu bar gauge for the limits of AI coding tools"
  homepage "https://github.com/faalbane/quickquota"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "QuickQuota.app"

  uninstall quit: "co.nextuptechnologies.quickquota"

  zap trash: [
    "~/Library/Application Support/QuickQuota",
    "~/Library/Caches/co.nextuptechnologies.quickquota",
    "~/Library/HTTPStorages/co.nextuptechnologies.quickquota",
    "~/Library/Preferences/co.nextuptechnologies.quickquota.plist",
    "~/Library/Saved Application State/co.nextuptechnologies.quickquota.savedState",
  ]
end
