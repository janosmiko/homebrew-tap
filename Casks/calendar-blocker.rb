cask "calendar-blocker" do
  version "0.2.1"
  sha256 "6fe085e8bc6f4a35294e017e1534a792d65078a7d71855fd47ef25229a069fd3"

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
