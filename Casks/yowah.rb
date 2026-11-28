cask "yowah" do
  version "1.0.0"
  sha256 "REPLACE_WITH_SHA256"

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
