class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.15/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "f80178f82dc0cf5940d0024122f3ba35aa2a2b7f053be0dd1769749335d2b271"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.15/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "e3719c6d87a6ee29247802c32c2e5974e50fb678d1bbb8eede69e8535ed8b87f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.15/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "32b9a3d70221b82f64f0c0902303d01afaef8314aa382245ae5e6ba5a524b39a"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.15/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "91aa47621f46659e70179787372d84540073841a1bd975fa4606b17e2e5bff32"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
