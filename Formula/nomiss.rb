class Nomiss < Formula
  desc "Engineering lifecycle map in markdown, kept current by your AI agents"
  homepage "https://github.com/seifelesllamseif/nomiss"
  version "0.2.23"
  license "MIT"

  bottle do
    root_url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.23"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "449a7c91cc01eecd6268a4c09f76eee197b890a75db64fc6796ec25c47de5c92"
    sha256 cellar: :any_skip_relocation, sequoia:       "c39872254e7511be161fb7fb4f5c6596e34bfbd8c88f17c4f3e0aba93f312f77"
  end

  on_macos do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.23/nomiss-aarch64-apple-darwin.tar.gz"
      sha256 "a2a62274aab56bb4f7b6efd60cbee6250ef0350614e6c9672004fec90ab48202"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.23/nomiss-x86_64-apple-darwin.tar.gz"
      sha256 "2fc77a828f7331bf0a1a26b4984d2a382c0e76c453f3ef314a6956d7825493b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.23/nomiss-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e0dd5631bb4e2e960697f725ae5d118d6c60571a1b4330b0cbc354ebe686d52f"
    end
    on_intel do
      url "https://github.com/seifelesllamseif/nomiss/releases/download/v0.2.23/nomiss-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5ddc7cb76b4b00a630fc3aea1f80f788f87aad5e5b42ab9825fb381e062a7e58"
    end
  end

  def install
    bin.install "nomiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nomiss --version")
  end
end
