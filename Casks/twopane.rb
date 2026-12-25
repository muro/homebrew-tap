cask "twopane" do
  version "0.1.0,508"
  sha256 "1e43a58797df1e0fa6d2f46e8c98b2c716b4b75a266d3a2e6810a4dfff330332"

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
