# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.21.1"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.21.1/groovelint-v0.21.1-aarch64-apple-darwin.tar.gz"
    sha256 "65b4820ca9325a43f1f66a5b4917267fb3675c8d8e057d62086b52547ca0ad5a"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.21.1/groovelint-v0.21.1-x86_64-apple-darwin.tar.gz"
    sha256 "5697ab47499baf3a2619abee132bce9479448241d8bf8d834dabdbdb59ff0b46"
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
