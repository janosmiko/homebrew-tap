cask "calendar-blocker" do
  version "0.1.0"
  sha256 "e9cb83522a2b1e8ccab4bde190b8cb81a99f802edbcf8c7dc8464007d6481652"

  url "https://github.com/janosmiko/calendar-blocker/releases/download/v#{version}/CalendarBlocker.zip"
  name "Calendar Blocker"
  desc "Menu bar app that copies events to your other calendars to block the time"
  homepage "https://github.com/janosmiko/calendar-blocker"

  depends_on macos: :sequoia

  app "Calendar Blocker.app"

  uninstall quit: "com.janosmiko.calendarblocker"

  zap trash: [
    "~/Library/Application Support/CalendarBlocker",
    "~/Library/Preferences/com.janosmiko.calendarblocker.plist",
  ]

  caveats <<~EOS
    The app has no Apple notarization, so macOS blocks the first start.
    Open it once, then click "Open Anyway" in System Settings > Privacy & Security.
  EOS
end
