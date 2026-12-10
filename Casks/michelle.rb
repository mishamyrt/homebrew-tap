cask "michelle" do
  version "0.4.3"
  sha256 "6b5028614d4cecf72cc9d721e2640be42f710e01f3ab2e4a294c9ed4f52e5fd5"

  url "https://github.com/mishamyrt/michelle/releases/download/v0.4.3/Michelle-0.4.3.dmg"
  name "Michelle"
  desc "Native macOS client for local coding agents"
  homepage "https://github.com/mishamyrt/michelle"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Michelle.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Michelle.app"]
  end
end
