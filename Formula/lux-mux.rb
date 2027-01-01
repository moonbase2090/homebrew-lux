class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.6/lux-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "2517877605eeccc24ba8010f34d0b585f9acd89b4966c3e13b710fc35c91d82f"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.6/lux-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "6a7e047f3ef11c79cea10185e782dc79ad9660d94cebf6293e949e68bb491816"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.6/lux-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5feb0ef90875491912b88fa35ab27582564688a96bb3a84f88907bb489a37852"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.6/lux-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "189e380a5f4c69231cb7b47991908215d1ffdec26566f47382a052eb90552b95"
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
