class Termamp < Formula
  desc "Internet radio in the terminal, with a playlist, an equalizer and a globe"
  homepage "https://termamp.com"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.1/termamp-aarch64-apple-darwin.tar.gz"
      sha256 "99b288777a46cd16c9d971022b8ade1907e0563554cf26a7ae6fbd3957b42ce5"
    end
    on_intel do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.1/termamp-x86_64-apple-darwin.tar.gz"
      sha256 "9e4f682b2badee78ece92b71c4c066577e4ccf24103b7d46a6b986d51774d3d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.1/termamp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b8870b32605efe1efe2518845fb3b326484d6c9ef80adc292e5ee4d7f44fe25"
    end
    on_intel do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.1/termamp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "342cf6f895fd0a24601b103302583550e031f02031bf2ab6fb71ab3d3d05303e"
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
