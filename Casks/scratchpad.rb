cask "scratchpad" do
  version "0.2.0"
  sha256 "fcc17a52d39a0a7375fd35d373727c1fb864cf32886635c3678b2415c6ce9203"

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
