class Noguess < Formula
  desc "Think an idea through, version by version, where no guess passes for a fact"
  homepage "https://github.com/seifelesllamseif/noguess"
  version "0.1.1"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "2508d8b7c92aeb0f57678c741d404ae781827159f4a5b348f6b5c69a024349d7"
    sha256 cellar: :any_skip_relocation, sonoma:       "fc9464be8214a2570c79414a4a83b35a599e64c09254c3cc533ac1ecece17f10"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "cba9c07983139747ea884a0b63548214f9aa868f9e36b2a256e3ce8385528a56"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7bfa23838becc1f87fb47f20335e8ff58835a7113a62f2df9cd9f5b7be5093f0"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.1/noguess-aarch64-apple-darwin.tar.gz"
      sha256 "220cc83363a29096e3205d0498817961bb8f85c29c1981c91b3b6990ddf328ac"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.1/noguess-x86_64-apple-darwin.tar.gz"
      sha256 "98b4c038a000b020cf6b2ae979c038ea2300e4607aed8aedee689cc27472e2a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.1/noguess-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7c92f2e9d344dcc3f7962d5b184ce4aa2d07838ccd7facfd7ced22e785fb4c1e"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.1/noguess-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a1eb3ed24694eb16196ce655eac2d7722ea1db0b3d6345ee620a99f0f8cd0248"
    end
  end

  def install
    bin.install "noguess"
    prefix.install "LICENSE", "THIRD-PARTY.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noguess --version")
  end
end
