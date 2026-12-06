class Gofunc < Formula
  desc "Capture and inspect Go runtime traces and profiles"
  homepage "https://gofunc.xyz"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.1/gofunc_0.2.1_darwin_arm64.tar.gz"
      sha256 "405e60dc1f898e270dea23bb92710c0ad4a4e6b5bfa7227c3ce950da1f0f8642"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.1/gofunc_0.2.1_darwin_amd64.tar.gz"
      sha256 "bc2f2761481447465995c294bcd4af6d7539b01d726499e11b709c43e11f1e21"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.1/gofunc_0.2.1_linux_arm64.tar.gz"
      sha256 "0bc2a27fc8482c6006bc67db9b20f7de911f239d69c0fa481edb05afda29a23d"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.1/gofunc_0.2.1_linux_amd64.tar.gz"
      sha256 "811363ead53540bcb30cb6fe4955e9971e56f727130448cb78a9f30c772cee0d"
    end
  end

  depends_on "go"

  def install
    bin.install "gofunc"
    pkgshare.install "lab-ui"
  end

  test do
    assert_path_exists pkgshare/"lab-ui/index.html"
    report = JSON.parse(shell_output("#{bin}/gofunc lab worker-pool -mode trace"))
    assert_equal 0, report.fetch("exitCode")
    assert_equal "trace", report.fetch("mode")
    refute_empty report.fetch("trace").fetch("events")
    refute_empty report.fetch("trace").fetch("goroutines")
  end
end
