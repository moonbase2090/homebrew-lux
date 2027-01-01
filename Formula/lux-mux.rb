class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.9"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.9/lux-v0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "2b17873b598743f7ec922dcf2a36fcc063a41ae31b421ac7298632d4f1219db5"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.9/lux-v0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "7473ef4ca582f072397946e6c2d420577318ba7c3728ec917cab817e9b9fe5f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.9/lux-v0.1.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57bb43166a1ae7f01203102bfd9259fbf1d224fa725ec796b142285983e9159e"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.9/lux-v0.1.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f01fd489295b24527cb7a5329c7300a9b9446d65fa4934cdfe059baf52b80839"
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
