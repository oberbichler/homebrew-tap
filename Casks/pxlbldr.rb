cask "pxlbldr" do
  version "0.7.0"
  sha256 "e8297221a02af95d1d794b2dfe3fcce77117588208a8f621147fe8cf40b41051"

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
