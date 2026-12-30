cask "pomodoro-blood" do
  version "0.1.1"
  sha256 "0283c51e6dfd0ae3646a5721f9b8a43b0f1324e7898a7b7a032157a6b6c67e77"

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
