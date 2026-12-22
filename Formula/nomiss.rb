class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.22"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.22"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1d34269ce73073a0a78195c0a7d9ad06a9ca83d26a1c4f52ca2c484ce9ec20b5"
    sha256 cellar: :any_skip_relocation, sequoia:       "cca8f4702dc3afb1a041be5c4788de459648985a0f52e73b4f4dfa5ea16256cb"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.22/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "e473f58bb0591e4df656289e155fe60957a0c162448d02bcc7ccd10b318d752b"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.22/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "0e7c14cab98e72a82ed20d46802a9738e0439d63ef1fd5d7b3ab78f4aff532bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.22/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e8fba3425abd76d07de09597752189e0890bb3e4ced2b6f8377f71097f0ff65c"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.22/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb53845e6620fd7597562a789e895ac7067d961be6b003abbf071e125483ea15"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
