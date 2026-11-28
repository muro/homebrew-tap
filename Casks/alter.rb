cask "alter" do
  version "0.1.0"
  sha256 "REPLACE_WITH_SHA256"

  url "https://github.com/muro/alter/releases/download/v#{version}/Alter-#{version}.zip"
  name "Alter"
  desc "Native macOS diff utility"
  homepage "https://aidistillery.dev/alter"

  depends_on macos: ">= :sonoma"

  app "Alter.app"
  binary "#{appdir}/Alter.app/Contents/MacOS/alter"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Alter.app"]
  end
end
