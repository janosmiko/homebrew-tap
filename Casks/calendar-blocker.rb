cask "calendar-blocker" do
  version "0.2.0"
  sha256 "8fbc6365fe6df0c6ff22e9ae7e9bf40167a171d140f8ba3e22f81d66b0850a59"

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
