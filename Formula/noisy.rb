class Noisy < Formula
  desc "Identify which processes are currently producing audio output"
  homepage "https://github.com/zats/noisy"
  version "0.1.1"
  license "MIT"

  on_macos do
    url "https://github.com/zats/noisy/releases/download/v#{version}/noisy-macos-universal.tar.gz"
    sha256 "bba005c867378661d55d569a24b8086a85ae14706f86d7de0563799db3764767"
  end

  def install
    odie "noisy requires macOS 26+" if MacOS.version < Version.new("26.0")
    bin.install "noisy"
  end

  test do
    assert_match "noisy", shell_output("#{bin}/noisy --help")
  end
end
