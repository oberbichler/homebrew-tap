cask "snapr" do
  version "0.1.1"
  sha256 "aa65db04e56711a4c79398d5c819d8f7ba2199b89a9887c30e36f8ae75f15009"

  url "https://github.com/oberbichler/snapr/releases/download/v#{version}/Snapr_#{version}_universal.dmg"
  name "Snapr"
  desc "Take and annotate screenshots"
  homepage "https://github.com/oberbichler/snapr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Snapr.app"

  # Snapr is signed ad hoc, not notarized: without this Gatekeeper refuses the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Snapr.app"]
  end

  uninstall quit: "xyz.oberbichler.snapr"

  zap trash: [
    "~/Library/Application Support/xyz.oberbichler.snapr",
    "~/Library/Caches/xyz.oberbichler.snapr",
    "~/Library/Saved Application State/xyz.oberbichler.snapr.savedState",
    "~/Library/WebKit/xyz.oberbichler.snapr",
  ]
end
