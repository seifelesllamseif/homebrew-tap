class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.4/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "801c572c28a2eea56a01eb906bef9cb288a1df299e5d14ef1177b61365f7d4fb"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.4/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "f958a3af1f11afdb2533abc4991558756cc4d55c8c3aad47596a9731499ad885"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.4/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1905b88a6e94366bae1890adf255da41662773bae4ae5303551f55f8d16aa994"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.4/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b22624bc897e23650bc5f35abc0083164ebfec56080d25dce6b77e6009de7e7"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
