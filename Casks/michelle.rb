cask "michelle" do
  version "0.4.1"
  sha256 "fc9c10862a147a39fa58f5c0ca452eb2844c930712ab7f4f6a13257e047ca1da"

  url "https://github.com/mishamyrt/michelle/releases/download/v0.4.1/Michelle-0.4.1.dmg"
  name "Michelle"
  desc "Native macOS client for local coding agents"
  homepage "https://github.com/mishamyrt/michelle"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Michelle.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Michelle.app"]
  end
end
