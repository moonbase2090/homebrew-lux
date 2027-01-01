class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.8"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.8/lux-v0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "4abfa98fc7aaed4d1bc55ebd08a2a003dc528f8ceb526d179f16bf373898f27f"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.8/lux-v0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "86ffe9a62ceffb0c514dc9c068302b1156da8054236383d75f3200794c87eb61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.8/lux-v0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c2f8c472fb19725a58f6b6346a6eccfbb210ee3b87b20ab4a497961e18b7dae"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.8/lux-v0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb5dfa531a232046789fb91195887f5be878d2f1335ba8657b3dda5823e60209"
    end
  end

  conflicts_with "lux", because: "both install a lux executable"

  def install
    bin.install "lux"
    doc.install "THIRD-PARTY.txt", "LICENSE"
  end

  test do
    assert_equal "lux #{version}", shell_output("#{bin}/lux --version").strip
    assert_match "upgrade", shell_output("#{bin}/lux --help")
  end
end
