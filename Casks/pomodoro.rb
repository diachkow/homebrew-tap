cask "pomodoro" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/diachkow/pomodoro.blood/releases/download/v#{version}/Pomodoro.zip"
  name "Pomodoro"
  desc "Timer in the menu bar, with a moon that wanes while you focus"
  homepage "https://github.com/diachkow/pomodoro.blood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Pomodoro.app"

  uninstall quit: "dev.diachkow.pomodoro"

  zap trash: [
    "~/Library/Application Support/Pomodoro",
    "~/Library/Preferences/dev.diachkow.pomodoro.plist",
  ]

  caveats <<~EOS
    Pomodoro isn't registered with Apple, so macOS refuses to open it the first time.
    Open it, click Done, and allow it in
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
