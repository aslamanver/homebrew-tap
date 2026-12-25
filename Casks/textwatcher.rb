# The release workflow of aslamanver/text-watcher updates version and sha256.
cask "textwatcher" do
  version "1.0"
  sha256 "6a370294f5fb805d448443fccc63d2163efb01301b4d0a79e7c1b60636e2a1de"

  url "https://github.com/aslamanver/text-watcher/releases/download/v#{version}/TextWatcher.zip"
  name "TextWatcher"
  desc "Corrects spelling and grammar in any app"
  homepage "https://github.com/aslamanver/text-watcher"

  depends_on macos: :sonoma

  app "TextWatcher.app"
  binary "#{appdir}/TextWatcher.app/Contents/MacOS/textwatcher", target: "tw"

  postflight_steps do
    # The app is signed but not notarized by Apple, so macOS would block it.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TextWatcher.app"]
  end

  uninstall_postflight_steps do
    # Otherwise macOS keeps trying to start the removed app.
    run "/bin/launchctl", args: ["remove", "com.textwatcher.agent"], must_succeed: false
  end

  uninstall quit: "com.textwatcher.agent"

  zap trash: "~/Library/Logs/TextWatcher"

  caveats <<~EOS
    First time only:
      1. Open TextWatcher from Applications. It then also starts at each login.
      2. In the System Settings page that opens, switch on TextWatcher,
         then switch to another app.
      3. Open TextWatcher again and choose Open Terminal to add your Gemini key.

    TextWatcher is not notarized by Apple. This cask removes the download mark
    that would make macOS block it.
  EOS
end
