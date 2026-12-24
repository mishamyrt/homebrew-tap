class OmniwmConnect < Formula
  desc "Connect Android phones to macOS over KDE Connect"
  homepage "https://github.com/mishamyrt/omniwm-connect"
  url "https://github.com/mishamyrt/omniwm-connect/releases/download/v0.1.1/omniwm-connect_v0.1.1_darwin_arm64.tar.gz"
  version "0.1.1"
  sha256 "57fc10596a7f13478b3c0835cb0b59e193bfe04f514218d1d1da389acd9fe4ba"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    libexec.install "omniwm-connect-daemon", "omniwm-connect", "OmniWM Connect.app"
    bin.install_symlink libexec/"omniwm-connect/omniwm-connect"
  end

  service do
    run [opt_libexec/"omniwm-connect-daemon", opt_libexec/"OmniWM Connect.app/Contents/MacOS/omniwm-connect-notify"]
    environment_variables MallocSpaceEfficient: "1"
    keep_alive true
    throttle_interval 15
    error_log_path var/"log/omniwm-connect.log"
  end

  def caveats
    <<~EOS
      Start at login with `brew services start omniwm-connect` without sudo.
      To install the optional OmniWM widget, link this directory into your shell/widgets directory:
        #{opt_libexec}/omniwm-connect
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/omniwm-connect --version").strip
    assert_path_exists libexec/"omniwm-connect/component.manifest.luau"
    assert_predicate libexec/"omniwm-connect-daemon", :executable?
    system "codesign", "--verify", "--strict", libexec/"OmniWM Connect.app"
  end
end
