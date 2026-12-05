cask "flyt" do
  version "0.1.0"
  sha256 "702b315d2ab02e5ac753657cb427d8e07c67a43d46f7ba9ebd799e626fd5092b"

  url "https://github.com/mishamyrt/flyt/releases/download/v#{version}/Flyt-macos.zip"
  name "Flyt"
  desc "Focus and break timer"
  homepage "https://github.com/mishamyrt/flyt"

  depends_on macos: :tahoe

  app "Flyt.app"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Flyt.app"]
  end
end
