class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.8"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.8"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e697331abe03b52705abf71c285bd2419200f33dd72518cced3a70b7b962662b"
    sha256 cellar: :any_skip_relocation, sequoia:       "109b49c0c16a3a7f8476a2e6c20716cb275f3370675492ca3bdb4a407f319912"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.8/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "f4bef22c5556a9ad3205b04746f174825028cb265e01d9d49d25572cc8ba0b47"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.8/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "50a7d9c0a0a474eae8d8ee2cd26d8de4528ba8d290d7d2de1c8ffa7786c611f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.8/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "100b2dd21a65b6b55db0fb6ea5433d87bfc5905197bfd30c434e712d55a7319b"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.8/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7f1f390e6bd7250d3c946b2380e492f923e4f18b3fc1b0019c53397041a5aa6"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
