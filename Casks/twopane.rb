cask "twopane" do
  version "0.1.0"
  sha256 "REPLACE_WITH_SHA256"

  url "https://github.com/muro/twopane/releases/download/v#{version}/TwoPane-#{version}.zip"
  name "TwoPane"
  desc "Native dual-pane file manager for macOS"
  homepage "https://aidistillery.dev/twopane"

  depends_on macos: ">= :sonoma"

  app "TwoPane.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/TwoPane.app"]
  end
end
