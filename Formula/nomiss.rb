class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.10/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "0861519cc76459301c4a989834de9e551e65a718a2eca34bf5d292f4245fc04c"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.10/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "f81492920b45329b594388d12345cc9570cc603d796de0123a119cd477e21c2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.10/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9cd3e6fdf12a010774bb5c478ff92625073367d224c2828ec3eb9a51e662c5e5"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.10/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e0c60b5a7b9cbc7a7255adc73a24949f82ec1343e8fdc1e5bcd2d3ec5391bf7"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
