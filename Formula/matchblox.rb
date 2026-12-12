# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.83.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.0/matchblox-darwin-arm64"
      sha256 "892af15e342a87f471098bd5a852a1de2b9892bb37b6ebb91b3b12f5f7414e2a"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.0/matchblox-darwin-amd64"
      sha256 "fe62bf64014a0e4296aaec1ffe5c03a8284a69c504534d361a30c271a5595770"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.0/matchblox-linux-arm64"
      sha256 "775302cd1ce70aa3af643e0d2b4a472c276af77ca0be558e30e62f9931a83224"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.0/matchblox-linux-amd64"
      sha256 "ff4762cfc064b7260aa6db74ce4247102afecbc8742f503b50f56f2eb56f1fe1"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
