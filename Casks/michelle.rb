cask "michelle" do
  version "0.4.0"
  sha256 "8c0c2059b91d6068cfbe18e2611cfdde52a01c7d6033fe48fe92aac6fe4318c0"

  url "https://github.com/mishamyrt/michelle/releases/download/v0.4.0/Michelle-0.4.0.dmg"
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
