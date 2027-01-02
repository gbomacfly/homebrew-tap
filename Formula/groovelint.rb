# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.25.1"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.25.1/groovelint-v0.25.1-aarch64-apple-darwin.tar.gz"
    sha256 "e49b507b43ed08a6c1ab8401b01fe55176839e5d36c0e6509b41d408d1a3fda5"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.25.1/groovelint-v0.25.1-x86_64-apple-darwin.tar.gz"
    sha256 "be14022d44b118142b6e5d24ad90b4fb60bce2d7bd5956c0bddeb35ee95e88b8"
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
