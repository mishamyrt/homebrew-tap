cask "markwasnice" do
  version "1.0.1"
  sha256 "39fa7b430264d4a292d600ec23723d9a5f77c1979a208e904876194979976934"

  url "https://github.com/mishamyrt/markwasnice/releases/download/v#{version}/Markwasnice-arm64.dmg"
  name "Markwasnice"
  desc "Opinionated Markdown editor"
  homepage "https://github.com/mishamyrt/markwasnice"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Markwasnice.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Markwasnice.app"]
  end
end
