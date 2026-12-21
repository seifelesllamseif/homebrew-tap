class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.15"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.15"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "61c7c6549e850844d0d10b83849550dd7dc554fa54682fda9d34159e3256e9bb"
    sha256 cellar: :any_skip_relocation, sequoia:       "4dc6fcbc63fe9d7ee750d6da0f3c69e4ae1a35a55838ce4a40a8f59a7764867d"
  end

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
