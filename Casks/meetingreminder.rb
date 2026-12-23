cask "meetingreminder" do
  version "1.0.1"
  sha256 "960fe3a31557107d1ce2a9e68079ee48164426b6ef847449cee8eb4a6a0c6180"

  url "https://github.com/faalbane/meetingreminder/releases/download/v#{version}/MeetingReminder.dmg"
  name "MeetingReminder"
  desc "Countdown to the next meeting that opens the call in one click"
  homepage "https://github.com/faalbane/meetingreminder"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MeetingReminder.app"

  uninstall quit: "co.nextuptechnologies.meetingreminder"

  zap trash: [
    "~/Library/Caches/co.nextuptechnologies.meetingreminder",
    "~/Library/HTTPStorages/co.nextuptechnologies.meetingreminder",
    "~/Library/Preferences/co.nextuptechnologies.meetingreminder.plist",
    "~/Library/Saved Application State/co.nextuptechnologies.meetingreminder.savedState",
  ]
end
