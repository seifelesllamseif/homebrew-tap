class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.17"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.17"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "eabefc3dada6091d80e99de975c5c93074cfb1fa4007e8e2c43dd99ebdaaeb77"
    sha256 cellar: :any_skip_relocation, sequoia:       "3a3b999d226ce6090d44a452f5bdc64a449e47518f71c1ff0cb1787e1695fa4b"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.17/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "413b770d3bfc26d4be1b0bed9b3afd1e67c1385f1f465e3b97550e594bb4b86f"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.17/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "e0cbef396ec00821ed7cf7c1cc01c95704a912685569efca61bdbc9f3e3592ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.17/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c556e8d050d203a23232856080ea1d523776b9dee6873715c1f895b7bb961903"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.17/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c556f52c96ef0fa20d0be7198ecd742b3f3c00c579e0ae718e43cc0f969c862a"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
