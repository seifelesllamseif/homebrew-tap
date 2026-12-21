class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.18"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.18"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e7860bf542e319f69a535ab0834b46334ca9c5fdfe54873eb89120e97444f393"
    sha256 cellar: :any_skip_relocation, sequoia:       "11ac5ea5f80bd02aed647022012ba66f60f7de6192711b328473df17e12d4491"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.18/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "1705ca72a7119b54e08f5493be6edeb357e1eeb7ddc947d990a092cfbfcb37b1"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.18/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "35c079acd6d63bea64b67c8b723c54392141c76b7572790ee9a8e8f4924589b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.18/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "73d5fbf27262e7df58ee31af77cc144beb908f0b2d32e72e38600a0b8fbdb877"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.18/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca1263c1e1761f7b2e803962853835ccd418976e112e621ab1082f826d34e39e"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
