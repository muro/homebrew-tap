cask "yowah" do
  version "1.1.0"
  sha256 "5128a9f36b2c272b099a0bb3111abc5223c59ee1d62cefd9b1f2449c3ccd52f6"

  url "https://github.com/muro/yowah/releases/download/v#{version}/Yowah-#{version}.zip"
  name "Yowah"
  desc "Native macOS diff utility"
  homepage "https://aidistillery.dev/yowah"

  depends_on macos: ">= :sonoma"

  app "Yowah.app"
  binary "#{appdir}/Yowah.app/Contents/MacOS/yowah"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Yowah.app"]
  end
end
