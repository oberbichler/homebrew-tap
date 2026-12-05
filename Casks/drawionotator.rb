cask "drawionotator" do
  version "0.2.0"
  sha256 "62ab0cf0198502597048d97d71ceb2a4affe33a9f78662327c5e7d1725bdc305"

  url "https://github.com/oberbichler/drawionotator/releases/download/v#{version}/drawionotator_#{version}_universal.dmg"
  name "drawionotator"
  desc "Draw.io viewer for pair-designing diagrams with AI agents"
  homepage "https://github.com/oberbichler/drawionotator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "drawionotator.app"

  # drawionotator is signed ad hoc, not notarized: without this Gatekeeper refuses the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/drawionotator.app"]
  end

  uninstall quit: "de.qaware.drawionotator"

  zap trash: [
    "~/Library/Application Support/de.qaware.drawionotator",
    "~/Library/Caches/de.qaware.drawionotator",
    "~/Library/Saved Application State/de.qaware.drawionotator.savedState",
    "~/Library/WebKit/de.qaware.drawionotator",
  ]
end
