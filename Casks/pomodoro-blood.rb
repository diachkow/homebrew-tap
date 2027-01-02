cask "pomodoro-blood" do
  version "0.6.0"
  sha256 "89ecacec8586e7c73e836d4e6f06a131bca136d9e7bebac4403155b02ea58038"

  url "https://github.com/diachkow/pomodoro.blood/releases/download/v#{version}/pomodoro-blood.zip"
  name "pomodoro.blood"
  desc "Pomodoro timer in the menu bar"
  homepage "https://github.com/diachkow/pomodoro.blood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "pomodoro.blood.app"

  uninstall quit: "dev.diachkow.pomodoro"

  zap trash: [
    "~/Library/Application Support/Pomodoro",
    "~/Library/Preferences/dev.diachkow.pomodoro.plist",
  ]

  caveats <<~EOS
    macOS blocks pomodoro.blood the first time, because it isn't registered with Apple.
    Open it, click Done, and allow it in
    System Settings > Privacy & Security > Open Anyway.

    There is a smoother way without Homebrew, where nothing gets blocked:
      https://diachkow.github.io/pomodoro.blood/#install
  EOS
end
