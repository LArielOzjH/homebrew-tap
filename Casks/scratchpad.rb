cask "scratchpad" do
  version "0.1.1"
  sha256 "cf6af50ccd11b4b99f84b4863055a956b8d8186f8994c4bed3dcbf06e08dc7a0"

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
