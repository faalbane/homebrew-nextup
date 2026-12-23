cask "quicknote" do
  version "1.0.0"
  sha256 "9527513ff713b585d283df9b96c387bb789a3b53c08afc84a65f83ff858bb29e"

  url "https://github.com/faalbane/quicknote/releases/download/v#{version}/QuickNote.dmg"
  name "QuickNote"
  desc "Plain-text note that is one key press away"
  homepage "https://github.com/faalbane/quicknote"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "QuickNote.app"

  uninstall quit: "co.nextuptechnologies.quicknote"

  zap trash: [
    "~/Library/Application Support/QuickNote",
    "~/Library/Caches/co.nextuptechnologies.quicknote",
    "~/Library/HTTPStorages/co.nextuptechnologies.quicknote",
    "~/Library/Preferences/co.nextuptechnologies.quicknote.plist",
    "~/Library/Saved Application State/co.nextuptechnologies.quicknote.savedState",
  ]
end
