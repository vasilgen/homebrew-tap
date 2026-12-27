class Termamp < Formula
  desc "Internet radio in the terminal, with a playlist, an equalizer and a globe"
  homepage "https://termamp.com"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.0/termamp-aarch64-apple-darwin.tar.gz"
      sha256 "83437b799c661914ce7e40bf208a995154b58eb52d4ab453cc037fe774072427"
    end
    on_intel do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.0/termamp-x86_64-apple-darwin.tar.gz"
      sha256 "8e1d238c026b1c9c9c7ad6f0bfc67c09755e1ad5aef88cec210a63f65a722e21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.0/termamp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be5680f00c99a352bf3654ac08f180d4f1803443b29028d4b2f57ad395ad5271"
    end
    on_intel do
      url "https://github.com/vasilgen/termamp/releases/download/v0.1.0/termamp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9753bb6a9cf410c0128dff02985cb0693b40792d01afe30255ed2256f66be88"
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
