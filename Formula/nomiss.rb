class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.12/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "f123e8395658982c8ee9ef240cf134a8759fbd96251ee2c306c7e0d327b75f16"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.12/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "16d81ce672adb98a8b7351e35727a2e85f8cbaa6614b2d8e544dda98ca892a0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.12/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2349fb8a3a40ee67bacfd2abf0951d9984da4c5530b64648e70af2063202d9e7"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.12/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "573c0b55655d04c1434a7f914bc15f1a39fe786cf5aac2ebc3867bc6b7255a23"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
