cask "zeyt" do
  version "1.13.0"
  sha256 "f5fed20d665abee7322350ef70ee8755b818fed48117e5b46a0524a72a199a1a"

  url "https://github.com/oberbichler/zeyt/releases/download/v#{version}/zeyt-#{version}.zip"
  name "zeyt"
  desc "Menu bar time tracking that asks what you are working on"
  homepage "https://github.com/oberbichler/zeyt"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "zeyt.app"

  # zeyt is signed ad hoc, not notarized: without this Gatekeeper refuses the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/zeyt.app"]
  end

  uninstall quit: "xyz.oberbichler.zeyt"

  zap trash: [
    "~/Library/Application Support/zeyt",
    "~/Library/Preferences/xyz.oberbichler.zeyt.plist",
  ]
end
