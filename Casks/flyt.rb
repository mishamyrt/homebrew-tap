cask "flyt" do
  version "0.2.0"
  sha256 "a3c328cf472397ed063d7068fbf65bad57baa7a5dbeb9ed4f3d1c603988f88e7"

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
