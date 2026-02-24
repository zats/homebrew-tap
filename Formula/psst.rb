class Psst < Formula
  desc "Identify which processes are currently producing audio output"
  homepage "https://github.com/zats/psst"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/zats/psst/releases/download/v#{version}/psst-macos-universal.tar.gz"
    sha256 "7855ddcda92071905cb0f2d7976d8c293892d0e18bfc5ffa52fe1206ee793f67"
  end

  def install
    odie "psst requires macOS 26+" if MacOS.version < Version.new("26.0")
    bin.install "psst"
  end

  test do
    assert_match "psst", shell_output("#{bin}/psst --help")
  end
end
