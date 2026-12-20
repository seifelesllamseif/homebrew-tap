class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.13"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.13"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0439d59375c1b5955948e9466d3ff26417d78c12047832f29676c03e0257428d"
    sha256 cellar: :any_skip_relocation, sequoia:       "b1bc9213e4f1a9ebfda67e3f91ceea46a8761095013c29be8ced46c57c9d49f5"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.13/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "6fce1cbfeac9754aed968910ea974c403aed03aab6a4866b5db5cbf78c797639"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.13/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "d1f8e11c2fc1ad2ec61615d44609f8811d590e86e3937e2daa5e4effda31b04c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.13/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd19ec9db25717a2fd671d6b33483e5931f41457a7de03de26f70d56fd77fd2e"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.13/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "904090fe702a4bd9f4c1196e712e00867806a53b6fff4a76734e771da80b14d0"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
