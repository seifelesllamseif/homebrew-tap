class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.14"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.14"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2745e668064062796660c366e2804b8f2037a4f72ddc4596409240816d31cde5"
    sha256 cellar: :any_skip_relocation, sequoia:       "c30d90763f83d6177f059560b832b98775e83041bf711674579b057744d09252"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.14/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "d5a31188583b68449bc659a22f0826c9521e219aa828415a04975e9f5f541402"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.14/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "6de33f000964c113aa3c923eed8acf7813c4f26d14fd3696a74e76319cf3cda8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.14/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1da2bc7f4ddd90d7f9d68b909bac79e266176e353c2302de8f7dc4cbaf4d3d77"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.14/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "988a903a5a26630321f5b5a31a7f451718fd401ed9aae15b8dd2c5c935fcb8da"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
