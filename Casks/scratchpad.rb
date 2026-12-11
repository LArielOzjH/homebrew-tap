cask "scratchpad" do
  version "0.1.2"
  sha256 "9a4a75e049b28ea34a7e37eb6a6e99e4adfb97348748a095f8e3dd5719ca909f"

  url "https://github.com/LArielOzjH/Scratchpad/releases/download/v#{version}/Scratchpad-#{version}-universal.dmg"
  name "Scratchpad"
  desc "Lightweight, keyboard-first macOS menu-bar todo utility backed by Markdown"
  homepage "https://github.com/LArielOzjH/Scratchpad"

  depends_on macos: :sonoma

  app "Scratchpad.app"

  zap trash: [
    "~/Library/Preferences/com.scratchpad.macos.plist",
    "~/.scratchpad",
  ]

  caveats <<~EOS
    Scratchpad is an unsigned open-source build. If macOS Gatekeeper blocks first launch, run:
      xattr -cr /Applications/Scratchpad.app
    (Or install with: brew install --cask --no-quarantine LArielOzjH/tap/scratchpad)
  EOS
end
