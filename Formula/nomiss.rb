class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.11/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "6f4ec9bd981fd71a519b61b9f7584fcb852b31ebae1d231165e6cb8bfe645a5d"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.11/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "90d30a0cc599b3e28ca0f227ceb3224774d22f4a322d0ca40f506141ca192698"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.11/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae210f42c01f15d43d49e6ccb39abc3ae0ded0487f5e0c58873b574ab686bd6e"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.11/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "048c07f874e0d9cabf9fd4013dae4a5a1c1a612459e1265ab1293ad23e838648"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
