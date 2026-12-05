cask "drawionotator" do
  version "0.1.0"
  sha256 "37a8487b9be7c96c6c70c9c8ecccab9a4f0ee5af878f699cc3d054d75c4ef524"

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
