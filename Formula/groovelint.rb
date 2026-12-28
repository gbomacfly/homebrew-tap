# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.20.0"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.0/groovelint-v0.20.0-aarch64-apple-darwin.tar.gz"
    sha256 "b4a34575cb7e5e87aa6a89dbd3555159d80e848048f10687c8db00ae37c3b752"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.0/groovelint-v0.20.0-x86_64-apple-darwin.tar.gz"
    sha256 "0440fc9e1bf19812b8c55af96211e922729a288690848507377dc109250d854e"
  end

  def install
    bin.install "groovelint"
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
