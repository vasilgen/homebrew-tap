class Termamp < Formula
  desc "Internet radio in the terminal, with a playlist, an equalizer and a globe"
  homepage "https://termamp.com"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.2/termamp-aarch64-apple-darwin.tar.gz"
      sha256 "74c75e0e41786ee9dcc4cc0f1d1d29e50d76a449242fdf36e265a6f28ed8924f"
    end
    on_intel do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.2/termamp-x86_64-apple-darwin.tar.gz"
      sha256 "426237d3050dc6c6be032d900895d38c9e6ff02068c22018c2cfc302b1043948"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.2/termamp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81a902b1d64820f1df695caa3fbb8bf91d3fb7e49f7317f6ef0532f69b2b3b10"
    end
    on_intel do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.2/termamp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39de562b792677cad9e205ce1d96c29d9647499a44f406918151f773657a8bba"
    end
  end

  def install
    bin.install "termamp"
    prefix.install "THIRD-PARTY-LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termamp --version")
  end
end
