class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.3.3"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.3"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f1184e2204b30a18dd731303bbfa314f3c9a31453c9dd87e5f0c5c6325e04356"
    sha256 cellar: :any_skip_relocation, sequoia:       "58e2896723a0023f6963f3bc40346c7cd67f8b0e8eec3004bb19b791d3a7ca71"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.3/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "4ca55160776cef867f378594da15755a092b6f8d5323a71f491a3859aae4bdc4"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.3/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "e4170115c87ad2b63295758cd1e2d12809e762cbc07e9341a10fad540c099d35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.3/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ab473f965b255c6b53310b07bdbf5695f0d1f3139e558331cc315140fc09ff7"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.3/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "199e33ff79eeb38fadefa09f6b78cf5c098e54055d6dbccecfa1a7aca757da53"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
