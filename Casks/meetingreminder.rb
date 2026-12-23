cask "meetingreminder" do
  version "1.0.0"
  sha256 "0907fa59d8e4cf1c3636bc13374a9344368071202c149277b05467a5cdb41aae"

  url "https://github.com/faalbane/meetingreminder/releases/download/v#{version}/MeetingReminder.dmg"
  name "MeetingReminder"
  desc "Countdown to the next meeting that opens the call in one click"
  homepage "https://nextuptechnologies.co/mac#meetingreminder"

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
