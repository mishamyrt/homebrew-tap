cask "srez" do
  version "1.2.0"
  sha256 "505907ec3c07ac4ea03036d49ace8c7ccdae755027ab54ee0d8488f87646a78f"

  url "https://github.com/mishamyrt/srez/releases/download/v#{version}/Srez-v#{version}-macos-arm64.zip"
  name "Srez"
  desc "Meeting transcription and summarization"
  homepage "https://github.com/mishamyrt/srez"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Srez.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Srez.app"]
  end
end
