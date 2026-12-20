class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.6"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.6"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e52d9ed1282fe75caf16aac2c798718a49c955532b4cc3efa9e5a473d3dff19b"
    sha256 cellar: :any_skip_relocation, sequoia:       "8083551be363ba4575be5c428ec8d78a0c493411810f7b1a673c670acbe43d54"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.6/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "9519a0d58adf952e15772db25c5ca4278d1860d7b7aae520824c681256043cef"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.6/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "2782f1fd236d75bef95e1a6424aab93e54ecc78ec380e271aef20fc5253bc0c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.6/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b93de3711d67fb33c80671eb68fb8b03b5c7d465853d53126d03b869e2ab9830"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.6/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "286f92ecad1a8c04ea646e6574533cd814aa13e271b6f2be1b9da0cca79638ed"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
