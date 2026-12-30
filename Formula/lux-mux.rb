class LuxMux < Formula
  desc "Terminal multiplexer and agent workspace for Bright and other terminals"
  homepage "https://github.com/moonbase2090/lux-releases"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.3/lux-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "44cd250d0df94fed4be415aece6932d599faa0824068610c3b2419c3f1c4f9c4"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.3/lux-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "ea00373504f50103ce8a347de743bf7e30ac84bfd9c713c5d91e499c90c15203"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.3/lux-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d122765d24b35ab1979702f0e1d7f9704eaeca020728a9a844bb1ca0895ae8dc"
    end
    on_intel do
      url "https://github.com/moonbase2090/lux-releases/releases/download/v0.1.3/lux-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96064eb2d65e0a2183632cf5aa4143105cb160b51587265e45aafa3d91fc29b6"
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
