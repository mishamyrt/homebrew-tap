class Coroner < Formula
  desc "Draw rounded display corners on macOS"
  homepage "https://github.com/mishamyrt/coroner"
  version "0.1.0"
  license "MIT"

  depends_on macos: :ventura

  on_arm do
    url "https://github.com/mishamyrt/coroner/releases/download/v0.1.0/coroner_v0.1.0_darwin_arm64.tar.gz"
    sha256 "a855c64ce399ac5e273d70200adbea45ca50115408ff90074b2985694b81fbbf"
  end

  on_intel do
    url "https://github.com/mishamyrt/coroner/releases/download/v0.1.0/coroner_v0.1.0_darwin_x86_64.tar.gz"
    sha256 "15115a6565bfbada6875ddcf45209a8533d12d209a6c29872e254e502b9077c3"
  end

  def install
    bin.install "coroner"
    pkgshare.install "config.example.json"
  end

  service do
    run [opt_bin/"coroner"]
    keep_alive crashed: true
    process_type :interactive
    log_path var/"log/coroner.log"
    error_log_path var/"log/coroner.log"
  end

  def caveats
    <<~EOS
      Start Coroner at login from your macOS user account without sudo:
        brew services start coroner
      Optional configuration: ~/.config/coroner/config.json
      Example: #{opt_pkgshare}/config.example.json
      Check changes and restart with:
        coroner --check && brew services restart coroner
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/coroner --version").strip
    assert_equal "OK", shell_output("#{bin}/coroner --check --config #{pkgshare}/config.example.json").strip
  end
end
