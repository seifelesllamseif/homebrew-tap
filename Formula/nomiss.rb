class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.16/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "7f37a360b2f859cb269a1c632d986e2696c310153a891766a000c958b53b29bc"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.16/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "3f29f75991cd73b8d452840ef6e2dff7783ee3b322522ee6a138890a5f40e33a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.16/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9304c8662e6f2db9b8574a48dcebaf528e4d57a2bd6aec397c646bfc288212db"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.16/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29526ea93c33810f73115c405a97f93bc6450bb244118a50213a1a09de0c1ef9"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
