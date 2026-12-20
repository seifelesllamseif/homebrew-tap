class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.1/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "01a5a3d67cb74dfa328509d6d41baed1cdc13dc31e08067e9930ff947c1c7f90"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.1/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "628c8d456e7aab59d97d06f7002e8fc0190b8522b9d5f70f9f061934254912ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.1/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d0a9b04ed36f2e9fcaeb51f714092de219ea3221c11ce7d7ef7657dc70269fe"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.1/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "787d945c49661421b2ac03f2e20aec983a94bab32232cef542e942c2073c2948"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
