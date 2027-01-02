# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.25.0"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.25.0/groovelint-v0.25.0-aarch64-apple-darwin.tar.gz"
    sha256 "ee378ed44c7e9b9ff96f0b925f9cedfea7302cda12148a880513b82fe3268a04"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.25.0/groovelint-v0.25.0-x86_64-apple-darwin.tar.gz"
    sha256 "1c53f52bcb66c10ab251c2a4647264d989b1251ca6513c7ca32a0d24ae6540b8"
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
