# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.24.0"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.24.0/groovelint-v0.24.0-aarch64-apple-darwin.tar.gz"
    sha256 "8f7a6ba186ab5a2d0dcd42e5faa3ace63f946ea8f11d805e50eb9404b0bc0731"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.24.0/groovelint-v0.24.0-x86_64-apple-darwin.tar.gz"
    sha256 "a300d1f6a4f432dfb3793d0aa3118c73afdce7d01a384d2612350131e023aec8"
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
