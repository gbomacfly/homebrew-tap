# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.25.2"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.25.2/groovelint-v0.25.2-aarch64-apple-darwin.tar.gz"
    sha256 "127d81114492ec27d35847fa60e716f6127059348e892e76f12514d7ba67fe1b"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.25.2/groovelint-v0.25.2-x86_64-apple-darwin.tar.gz"
    sha256 "6f197fef53e3f17a3e1b61fe2e651e58db835dbedfdbee6176edc2c5008f52cb"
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
