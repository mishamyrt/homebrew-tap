cask "tuna" do
  version "0.1.3"
  sha256 "25b536569342c39f64056f2e06a36a1d077058eedff4606bc31279a86cd408f8"

  url "https://github.com/mishamyrt/tuna/releases/download/v0.1.3/Tuna.zip"
  name "Tuna"
  desc "Stereo monitoring calibration and parametric EQ"
  homepage "https://github.com/mishamyrt/tuna"

  depends_on macos: :sonoma

  audio_unit_plugin "Tuna.component"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{staged_path}}/Tuna.component"]
  end
end
