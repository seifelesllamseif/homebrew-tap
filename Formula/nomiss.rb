class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.2/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "bd21e481919637cb0b8e91feaf48f68f577c7196013bea45ca39ed15bf827426"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.2/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "14efda90948182c701539d9d1d70a6c0eb4c998f6ac0e518b8f8333f05cdf36b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.2/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3a27cb41f37801e0fef68aa76c5078001f8d9629e15c9608ad78577f4fe4f3cf"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.2/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0abeec90be6834f5b222295555408f7f007a785764196cf5123ded2b059c600"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
