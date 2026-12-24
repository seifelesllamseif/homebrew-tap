class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.3.2"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.2"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "bced89a2efc561bae476b810d77e3099dad7a305bec921073df68d4be5a89f0e"
    sha256 cellar: :any_skip_relocation, sequoia:       "24e44afac24c5cd8c1b15eba68f8d260353f4732f483058b7a8faca6c477aedf"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.2/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "6cdae59e6522a97bbc11aaab297e1c02cc2d6f4e3593d004e20a2ab3dbb6b23c"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.2/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "9cc3dc595c38f86d2c1657c375d1f05ca82cd9425bd142ef60682d20d94cf083"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.2/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ddcc7752079e50fb1dc30b9131e759481789a4d10ba3d290529c438cce04d2dd"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.3.2/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fec1eafdf657f655eee58e5271c51763a9f930ee28eaee22d8213c39d72b4c48"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
