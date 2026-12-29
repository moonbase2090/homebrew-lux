class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.2/lux-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "3021b3fd3a485c382bfb98ba71a05bd05cddb1579af18530c009f153e8155245"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.2/lux-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "e11e4cb2d442d167f5aed5333fadaed310686c8cfb31db22776ceb48ca1d2f1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.2/lux-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9947d4936d27da16432e4bcfa50a2c37538cf0a43c1d1d8b2b7d44aab236ef3e"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.2/lux-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "194e8335c1d37d65bd2884e8154fb85e29b7661aae55ff4068fffbaa083ce574"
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
