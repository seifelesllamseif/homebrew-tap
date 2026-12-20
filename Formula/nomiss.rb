class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.3/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "676be657b8f48e02cbea05382f9b2aed4be31fb1cd9fbc1d8552c045eecced68"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.3/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "07357433aac3bf6bcb1b8067691c0d1214186c9e2e19cceb0f23c4c1bd7a72f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.3/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "853a2859991fa04a6e38e1808814f0607a42473b8351e652e2aa8ad95916a09c"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.3/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7951b63c95a348cd8ed46a4b7db10def7386e554df785a260327233a6cf3db22"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
