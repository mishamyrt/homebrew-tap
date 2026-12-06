cask "michelle" do
  version "0.4.2"
  sha256 "480c0eb4ab5c6d8fcce631ecfe282c228f58f95b6e73ea9b4b658b3ef85f5dfb"

  url "https://github.com/mishamyrt/michelle/releases/download/v0.4.2/Michelle-0.4.2.dmg"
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
