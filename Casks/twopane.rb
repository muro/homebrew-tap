cask "twopane" do
  version "0.1,502"
  sha256 "b0979a8925660cae5ee368b3f063bbe0a1e206fdf31904b54d6836724ca41714"

  url "https://aidistillery.dev/twopane/TwoPane.zip"
  name "TwoPane"
  desc "Native dual-pane file manager for macOS"
  homepage "https://aidistillery.dev/twopane/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "TwoPane/TwoPane.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/TwoPane.app"]
  end
end
