cask "alter" do
  version "1.0.0"
  sha256 "0e15684880c3d655aa6a2bfd3fba0fedf760e4834acdec9a93d712ec0a4091a1"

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
