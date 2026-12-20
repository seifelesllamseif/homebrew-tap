class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.0/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "ad3e183212b49b1bf694b638c902096e5fc56dcbe37a3dc070c1691a179adc54"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.0/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "d41eb2cb8f15e2e0666559eab742b8aded16867ddeb5dab213cb7eceb0adcce0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.0/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b71922dd5d15f7b146c47b5b478ca15989d5b6989d3bf365b3b6f1ea79d29de"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.0/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "050d0794fb18d4067dfdfb460cd5ed6e7e8dc9039b0e67389fba110d3b1ef14a"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
