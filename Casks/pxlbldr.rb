cask "pxlbldr" do
  version "0.5.0"
  sha256 "284a8c5b8481fd4c5ab09fb61d3cc25df51a51388b9306c1191e1908394372ce"

  url "https://github.com/oberbichler/pxlbldr/releases/download/v#{version}/pxlbldr_#{version}_universal.dmg"
  name "pxlbldr"
  desc "Browse, archive and clean up the photos on an Android phone"
  homepage "https://github.com/oberbichler/pxlbldr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "pxlbldr.app"

  # pxlbldr is signed ad hoc, not notarized: without this Gatekeeper refuses the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/pxlbldr.app"]
  end

  uninstall quit: "xyz.oberbichler.pxlbldr"

  zap trash: [
    "~/Library/Application Support/xyz.oberbichler.pxlbldr",
    "~/Library/Caches/xyz.oberbichler.pxlbldr",
    "~/Library/Saved Application State/xyz.oberbichler.pxlbldr.savedState",
    "~/Library/WebKit/xyz.oberbichler.pxlbldr",
  ]
end
