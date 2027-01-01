# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.23.0"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.23.0/groovelint-v0.23.0-aarch64-apple-darwin.tar.gz"
    sha256 "f0962aa2b6d3c2e34ca0369e260ade4be6f2c8e051fd106087b83c63bfbf3487"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.23.0/groovelint-v0.23.0-x86_64-apple-darwin.tar.gz"
    sha256 "1a7401bb2c4f23b8c6d41b59e6002898d786d6c472a05f0428a7b5121ffc4a74"
  end

  def install
    bin.install "groovelint"
    man1.install "groovelint.1"
    (man/"de/man1").install "groovelint.de.1" => "groovelint.1"
  end

  def caveats
    <<~TEXT
      Start it with your music folder, then open http://127.0.0.1:3230
        groovelint serve ~/Music
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/groovelint --version")
  end
end
