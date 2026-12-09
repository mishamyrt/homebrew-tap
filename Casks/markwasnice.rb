cask "markwasnice" do
  version "1.0.2"
  sha256 "7683251c1269a72ef44c6dd0fdef818e871a7ffa0dad7ef7638d5a8cf2b26289"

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
