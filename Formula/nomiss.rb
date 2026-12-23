class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.3.1"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9006df9c8d24cf060c25dcac79f763fcfeee09f13b876d7563eeb30d0d53838d"
    sha256 cellar: :any_skip_relocation, sequoia:       "7020b836b740bc42b2cff0e65247cda79f334ec075ca085c2910be8635f46664"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.1/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "f115aba05bf23f2499ab6d2be24a98bbfbf8f729755077876bfaa3e7ff6d111d"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.1/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "ef18bec58a01ec4948f037725d8860ae19383ef9ce58094fcfe7702a5343abd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.1/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10045d95add0c7793c22104eef460f549aa1138a0d86870abd739fd21cc08338"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.1/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5e7cf6b2b90afca3f0536a333711e6f0ec515a47f5cab295fc2d705e32f3e607"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
