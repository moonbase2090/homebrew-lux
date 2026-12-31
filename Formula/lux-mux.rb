class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.5/lux-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "1f34b1e5a1ad5f0434aa4ebe84a784bf2faee077b4f37d783d7e514d700c3808"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.5/lux-v0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "66179d7a541e22cbfa3655a0895781721b8177c81ade97bfba8b1973ad572842"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.5/lux-v0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29476c6dfc4726861c8bf3793d58de709cab59b29597f63428132ffc551cfc23"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.5/lux-v0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "164998238f309ef30f8f1264f6db195df8db4d9e1d8ff16d348042f484abbb1c"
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
