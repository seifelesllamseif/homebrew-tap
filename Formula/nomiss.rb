class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.5/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "f0a849e20a5a197afae0675b6732521f2504438020b5dc2e5c02826dfb88851f"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.5/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "1a4d16a015b60fe578f315e71ab676071fccc6ecff4f3a0128eaf3a775fcf870"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.5/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "28abdf0210efa2e0fba541874fcf23837daea0e70f8c4c518b97f3a14f000525"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.5/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53c4a52991c339c726de9df7bd3d9db3c46ace6849368b267138852e09321095"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
