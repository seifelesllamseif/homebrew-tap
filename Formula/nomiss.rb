class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.3.0"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c4c91bf5e537ac97eff9fad46fddf7a2c4be51eca52d75e71100c1498c61ec4c"
    sha256 cellar: :any_skip_relocation, sequoia:       "90eebdef86cedf3251db7eca188396b4d51c1e71cf63cc7e36abb9358f5fe4a1"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.0/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "e57696424a70af41232d487e2011cfdd0ebbe28a8183fbf10af281f041291d59"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.0/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "072f3da9060f3ea9d35a4c9d6a73a5b95dec59778ea952398690b9d4384e06bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.0/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bb05e58bf883a34996563d401077183541b4941bb1aa3e1848d5a6752841b920"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.0/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2d8b0f843229f1e7c431704145744f4681d240eadec99e2ea161cb5078d452db"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
