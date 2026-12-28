# Written by the CI of https://github.com/gbomacfly/groovelint, changes here are lost.
class Groovelint < Formula
  desc "Checks, tags, sorts and looks after your music library"
  homepage "https://gbomacfly.github.io/groovelint/"
  version "0.20.3"
  license "Apache-2.0"
  depends_on :macos

  on_arm do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.3/groovelint-v0.20.3-aarch64-apple-darwin.tar.gz"
    sha256 "648294ec8a73df43a9eb2ea2d723f27062fc2be9b74aeaccd2f10d19b618cdcb"
  end
  on_intel do
    url "https://github.com/gbomacfly/groovelint/releases/download/v0.20.3/groovelint-v0.20.3-x86_64-apple-darwin.tar.gz"
    sha256 "dc3080b656f71324e8f46f2482a8b5bf91429301676390ff6737d76355504ee7"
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
