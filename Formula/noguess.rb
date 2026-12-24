class Noguess < Formula
  desc "Think an idea through, version by version, where no guess passes for a fact"
  homepage "https://github.com/seifelesllamseif/noguess"
  version "0.1.0"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8bc8de021aefbec1b3c454c5056043e340b881245b1e344ceab11a31cdb5e3b7"
    sha256 cellar: :any_skip_relocation, sonoma:       "26e52398e00cfbc9e830885cf433da01a519b2cd40db832f9f187cfa7c41c464"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "374d5cd11169411d57767b672abc89708705fa2dd0538cb5fa4e62da6cd4e0aa"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cf2cd826c24067d6441f0c309a0e1f539df2298d1b4d1e6275af952cf59e9c86"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.0/noguess-aarch64-apple-darwin.tar.gz"
      sha256 "6970910d0638efd688a9aea6f74b11a2d3a11b1308614231ea9f535bf25736a8"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.0/noguess-x86_64-apple-darwin.tar.gz"
      sha256 "d05a39d181bf4544a2794fe1a2477454652e90f18534f2d330c2b4b86efabdea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.0/noguess-aarch64-unknown-linux-musl.tar.gz"
      sha256 "51bf6e4a1746c47aa0f0620a2cf0f0892b1908597ad56428cf1983680cbec956"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/noguess/releases/download/v0.1.0/noguess-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7774c61e39e707031e6c644dcca4e748d039d896d23ceb1633b8939a34a841a3"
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
