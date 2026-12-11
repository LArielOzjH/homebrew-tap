cask "scratchpad" do
  version "0.1.0"
  sha256 "49864baf2b1d3af1f95c334cd58d1db31bd15ba23e6d338460ab163ff8ce057c"

  url "https://github.com/LArielOzjH/Scratchpad/releases/download/v#{version}/Scratchpad-#{version}-universal.dmg"
  name "Scratchpad"
  desc "Lightweight, keyboard-first macOS menu-bar todo utility backed by Markdown"
  homepage "https://github.com/LArielOzjH/Scratchpad"

  depends_on macos: ">= :sonoma"

  app "Scratchpad.app"

  zap trash: [
    "~/Library/Preferences/com.scratchpad.macos.plist",
    "~/.scratchpad",
  ]

  caveats <<~EOS
    Scratchpad is an unsigned open-source build. If macOS Gatekeeper blocks first launch, run:
      xattr -cr /Applications/Scratchpad.app
    (Or install directly with: brew install --cask --no-quarantine LArielOzjH/tap/scratchpad)
  EOS
end
