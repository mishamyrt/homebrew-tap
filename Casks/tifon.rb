cask "tifon" do
  version "0.1.1"
  sha256 "2e25fd39f3f81260d3e05f119de99736d62f5466888d1540c6ef3203e6b88227"

  url "https://github.com/mishamyrt/tifon/releases/download/v0.1.1/Tifon.zip"
  name "Tifon"
  desc "TIFF and BigTIFF viewer for orthophotos"
  homepage "https://github.com/mishamyrt/tifon"

  app "Tifon.app"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{staged_path}}/Tifon.app"]
  end
end
