class Gofunc < Formula
  desc "Capture and inspect Go runtime traces and profiles"
  homepage "https://gofunc.xyz"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.3.0/gofunc_0.3.0_darwin_arm64.tar.gz"
      sha256 "1aa143f18d7c363de06c3b820d409eda5195a3c414ca142ea891a7479b8c736b"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.3.0/gofunc_0.3.0_darwin_amd64.tar.gz"
      sha256 "0958440633c03e9acbb318e41fffdd68f3bea766fc98e31b510962edfe0ecd7a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.3.0/gofunc_0.3.0_linux_arm64.tar.gz"
      sha256 "966b41c3116220cad4b79d407191827ce5254ce8ead80eae2d937bfbb089d0e1"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.3.0/gofunc_0.3.0_linux_amd64.tar.gz"
      sha256 "22507d0587a2fe87a2f126bb08e215814cb21f14b09e31c336e2d4ec585774cb"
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
