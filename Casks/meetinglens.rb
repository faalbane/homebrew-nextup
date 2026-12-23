cask "meetinglens" do
  version "1.0.0"
  sha256 "c3529e6915c9502d8ac2b9ec3ca504196c21d193f7823fb897e96fbacca5771b"

  url "https://github.com/faalbane/meetinglens/releases/download/v#{version}/MeetingLens.dmg"
  name "MeetingLens"
  desc "Meeting transcripts and notes made on the device"
  homepage "https://github.com/faalbane/meetinglens"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "MeetingLens.app"

  uninstall quit: "co.nextuptechnologies.meetinglens"

  zap trash: [
    "~/Library/Application Support/MeetingLens",
    "~/Library/Caches/co.nextuptechnologies.meetinglens",
    "~/Library/HTTPStorages/co.nextuptechnologies.meetinglens",
    "~/Library/Preferences/co.nextuptechnologies.meetinglens.plist",
    "~/Library/Saved Application State/co.nextuptechnologies.meetinglens.savedState",
  ]
end
