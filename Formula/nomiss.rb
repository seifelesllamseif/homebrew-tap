class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.25"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.25"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "51047d1831a1b7d6087be3f7b4cc951541ff6a05cc11841768f13a1efa39e1a0"
    sha256 cellar: :any_skip_relocation, sequoia:       "591ab7e70f984684d2bfff34144779b78c34902a20bb43da91b393cc204deedc"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.25/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "5b98a886edda344639d98b484ec479fc5d918a50aa6aff4d2c6f1d5d2e4a63b3"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.25/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "b1e0b46640a57ed60b053bf66ded32cd3b992ea78f1fab4d3da5b0e85694c653"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.25/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d73ba6d55db31282d773f238b6c088c5f6f77487b8c89da072252269d7362606"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.25/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf1c5f21a3d1b16001fde921eaf5e576eca094b111459fae48ac0358480405e1"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
