cask "tifon" do
  version "0.1.0"
  sha256 "5a60731bdb6d17258a2e07e0bca6a5dd84b071485052bc46a0f0d5dcc2c3ae9f"

  url "https://github.com/mishamyrt/tifon/releases/download/v0.1.0/Tifon.zip"
  name "Tifon"
  desc "TIFF and BigTIFF viewer for orthophotos"
  homepage "https://github.com/mishamyrt/tifon"

  app "Tifon.app"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{staged_path}}/Tifon.app"]
  end
end
