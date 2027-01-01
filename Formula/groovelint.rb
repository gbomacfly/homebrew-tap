# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.22.0"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.22.0/groovelint-v0.22.0-aarch64-apple-darwin.tar.gz"
    sha256 "92b8554e86502c769647c7b2e7ac78c01c22097786eb07ba5648cb662c14b92b"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.22.0/groovelint-v0.22.0-x86_64-apple-darwin.tar.gz"
    sha256 "ba88615a434fa85ab15a2c9cb73682833a7a5d5429982111ba1324a61b548628"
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
