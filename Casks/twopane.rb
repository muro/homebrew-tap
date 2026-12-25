cask "twopane" do
  version "0.1,503"
  sha256 "973ae9ff0aadfa155bd60ee8a19754ba0a9dc0ffe5edb682c661f2aa3973f6dd"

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
