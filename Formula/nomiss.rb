class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.24/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "9828f182627f67e7f09ac0987f24548b4779fab22e2f04432b5e948adf5698f0"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.24/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "792cda362340f9bfd14d9bd1f04d3db0b4ebbbce026ca0524f7ed7ff392abe34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.24/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4369eb3d3e4676c24cda5a4a203718206f48a2a18bc9a63bd36b3b5a82ad2dbe"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.24/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c959729641350a57244cf4c7186bbc7e03affb9988ab86bc258e2d2ee9c87643"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
