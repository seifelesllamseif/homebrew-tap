class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.9/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "d5094a4b5723106089e107c5dbb051fd7ca0c054cb9176ef3145ce2c919ec44b"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.9/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "7ff565a825fa920a76da3871f54cf2cad2c9c48386c6f0b6608bfe300349611b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.9/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b2ce10d781753caad4f2fabf2627cb5a251dc4f2aaaf66df8a3b3d3d38786d2"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.9/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9746e2e54b25d9e922ac63aa2ed673b108bb515d3f85baeaf4278074938ccf64"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
