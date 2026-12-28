# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.20.1"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.1/groovelint-v0.20.1-aarch64-apple-darwin.tar.gz"
    sha256 "a1f66d5bdd2cf02309503394ca63b00e65e9037b5a028dc25138fc1c73f88ab8"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.1/groovelint-v0.20.1-x86_64-apple-darwin.tar.gz"
    sha256 "8f1bfbf5f23ad5b6d56f85ae2ea3e5dd38929866176d3890cbc45cd6558e261a"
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
