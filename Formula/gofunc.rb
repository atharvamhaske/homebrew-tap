class Gofunc < Formula
  desc "Capture and inspect Go runtime traces and profiles"
  homepage "https://gofunc.xyz"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.1.0/gofunc_0.1.0_darwin_arm64.tar.gz"
      sha256 "f84f50ce014248a78ee37e7b116ac42d97b1bbbfd4e8503bf68e01a2bc1d18f3"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.1.0/gofunc_0.1.0_darwin_amd64.tar.gz"
      sha256 "f4a208489c71b3d1ea80dc2e6fe4d9811b2255847cd8e218aeb9b76cd728101e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.1.0/gofunc_0.1.0_linux_arm64.tar.gz"
      sha256 "7650d116beb508d4333ee7f15fb6a33a77ea864e63fec8afb3a7ad9bb80ee084"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.1.0/gofunc_0.1.0_linux_amd64.tar.gz"
      sha256 "171eb0c73dbb23c7673a143489f617bc9c0aa157d19b4475be4ea2b280e5d865"
    end
  end

  depends_on "go"

  def install
    bin.install "gofunc"
  end

  test do
    report = JSON.parse(shell_output("#{bin}/gofunc lab worker-pool -mode trace"))
    assert_equal 0, report.fetch("exitCode")
    assert_equal "trace", report.fetch("mode")
    refute_empty report.fetch("trace").fetch("events")
    refute_empty report.fetch("trace").fetch("goroutines")
  end
end
