class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.19"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.19"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2fea9f11bacd1fcd08ab878a919de662069790b33dc26d7670b6f874d914c77e"
    sha256 cellar: :any_skip_relocation, sequoia:       "2c3bccb32704dad197e8b3979ca1465801048d22e63d95697f79d5c1b475311f"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.19/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "027bca0bc6fbdbcd5807d7bd93340f4d9fa082e55ace4e967bc201bdfb2d8c0e"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.19/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "0e8cfda76463791cea7a923b919f3c756d6e0352a1e3b668903a5a540a5afd81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.19/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fa04934ad7f014aa98035a55d914eb238aafba1312c2015f19a76faf1e7abe5"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.19/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "005fcf14d9e0351ee6492a1f48ffefd8c89d6f121932569f75c041e126294389"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
