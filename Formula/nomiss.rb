class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.20"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.20"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "36c70de2271d1e378e21db49c4b0492a44d9710d34cc23f9ed3d6bdf0c5c9b7b"
    sha256 cellar: :any_skip_relocation, sequoia:       "615d3813175a7505c9c24549ce5504abf4b838b3b059e0e088aa20c3771f9f54"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.20/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "5ce2bf4b4bb1005b8c09e3b02d8b8300bc0daed408c81de1d07c8929ea221d93"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.20/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "6f355c3b7f65485fecce68128480ba4a1ddf469f4d111a3d24931cd77a0c507a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.20/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7fddb52164294a888e35a3ff78f16632589ce824c59630dbc05f96d5faf0393c"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.20/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d48128e1a50d5c0ad5e8928daafd05aafe187220404ac0caeeffd41318036d6"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
