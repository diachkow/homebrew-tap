cask "pomodoro-blood" do
  version "0.5.0"
  sha256 "75d524473a5bd891ebb5338d3d8e36d1f6786ee849a8f70582a56677b45311df"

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
