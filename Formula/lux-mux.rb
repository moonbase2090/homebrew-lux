class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.4/lux-v0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "d78e6ff15f665f7350e82c592d8dedb4e9426409cc9c5db83d56839a23b283f4"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.4/lux-v0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "d9feb1f42d4e59681d16f8d38c78af65ef3b6c09ead90090b97bbd3d58d19ace"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.4/lux-v0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdc2d54b20a20654503ed884115de6b06c745b2b833449b5b29ab8ecfb251eef"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.4/lux-v0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c33588b7df553490371796cafa0d5814ee8f2b228f672fc3883a34a232f693dc"
    end
  end

  conflicts_with "lux", because: "both install a lux executable"

  def install
    bin.install "lux"
    doc.install "THIRD-PARTY.txt", "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    assert_equal "lux #{version}", shell_output("#{bin}/lux --version").strip
    assert_match "upgrade", shell_output("#{bin}/lux --help")
  end
end
