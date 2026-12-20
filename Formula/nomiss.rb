class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.7"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.7"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0a6d1656d4dd4405c3d2db671bdef630f60f1d02cd702d5aa9d1512c661b96e7"
    sha256 cellar: :any_skip_relocation, sequoia:       "b869bd6554de0b4664c6db06d307e8e3af7d04a9d32ccfc87230edcf7f51b073"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.7/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "4994b8b5a78db7cf9be9a3af1e2270441014833e9ca67f4d24b048e34c81b065"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.7/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "bc315c2a35d5a30bbc0c46a6530ed046774ee7de0e3dbc072bab93400c43a0ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.7/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c4e2c7a505b911acc36c53c112e1d172a77d7e1b51e64b5b5ad9ffed04f7cf00"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.7/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cbfb88bef396f580cf2d6a8b60f034df2035bfcb4ce480523c56d533f9687bea"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
