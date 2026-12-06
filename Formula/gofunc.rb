class Gofunc < Formula
  desc "Capture and inspect Go runtime traces and profiles"
  homepage "https://gofunc.xyz"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.0/gofunc_0.2.0_darwin_arm64.tar.gz"
      sha256 "faf3dbdb8dc070652572987fb553a7a04d8676cce9f857808d41130b808ffa5a"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.0/gofunc_0.2.0_darwin_amd64.tar.gz"
      sha256 "171c59ac20da050b7f54b6e5dd7e865286510ceb0bf8f8f9e092b8f465c01121"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.0/gofunc_0.2.0_linux_arm64.tar.gz"
      sha256 "e92a9d08ee1606adddab6e46106ad46f25e169d79247a856b66fe073894b8c62"
    else
      url "https://github.com/atharvamhaske/gofunc/releases/download/v0.2.0/gofunc_0.2.0_linux_amd64.tar.gz"
      sha256 "11b2606baba77cb111d125ce25bc85f2c2ddf6719989cd772a790bd1d4ea801f"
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
