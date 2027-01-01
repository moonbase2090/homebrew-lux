class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.7/lux-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "462fcd058e2c3a87b1c7c2fa970d8e808434677361e9bf85e53a3080f0cad298"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.7/lux-v0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "ff4051c1c2ea67a731b05fcd4b5e6c914ca75e2aa4c51e4a045a95a8c70b928a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.7/lux-v0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8acf293605ff311a74d12100c979a4d7e94b369132bb053c09fbba8cdcec6a05"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.7/lux-v0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ade4e45f4620ed390ad4a5023b5ee1b4148e9f59d5a0c163eb1fd7e449f7a5c"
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
