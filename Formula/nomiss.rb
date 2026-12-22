class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.21"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.21"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "070a80184c27eb6925c97853725182bf8b5a1a68dcbe21cc3f546cc7585ff674"
    sha256 cellar: :any_skip_relocation, sequoia:       "a713e10ea35253fe5873abaa0f22e0a675984508816d6d47b8848ce2003d9dc3"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.21/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "26d2c4488153eaec5379ebc16de2248ba572e43f4b5b06f8e213a022b4577db0"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.21/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "679332b44a4dfd06d4f278a2f4cc897f11e205eef8df2f2c4c1ec9e2d54dc3b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.21/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "251cc84bbc9d2af3b27c6d2335f8be6acccd3ae690f690e11fe45dc53c09d4b2"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.21/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ab868213d1c4fe3db6d9c98dde5732c0fccf2aa630befa73dc6470af96bc75d4"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
