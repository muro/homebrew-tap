cask "yowah" do
  version "1.1.0,50"
  sha256 "4d93cc00733c6810fa36a5eb11750dad78ba5cbdbaebac9628da21a3d068688f"

  url "https://aidistillery.dev/yowah/Yowah.zip"
  name "Yowah"
  desc "Native macOS diff utility"
  homepage "https://aidistillery.dev/yowah/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Yowah/Yowah.app"
  binary "#{appdir}/Yowah.app/Contents/MacOS/yowah"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Yowah.app"]
  end
end
