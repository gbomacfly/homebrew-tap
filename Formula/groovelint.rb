# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.20.2"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.2/groovelint-v0.20.2-aarch64-apple-darwin.tar.gz"
    sha256 "8a7ca7b040aecc825fa68499ce20c59e0017f51733334e4174222f0184f84cef"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.2/groovelint-v0.20.2-x86_64-apple-darwin.tar.gz"
    sha256 "a38ab7194bf5f1401190ee50829e7ef51832320742c11a9527faa07b514233a9"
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
