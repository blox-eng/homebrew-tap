# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.95.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.1/matchblox-darwin-arm64"
      sha256 "456319725bd45217e852b1c2bff05c9e2744d9272d318d663d1547ba0bb67986"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.1/matchblox-darwin-amd64"
      sha256 "d37666ac7cb27ac4d7ee2feeede015f000f223df30194948be965dc8ed118a55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.1/matchblox-linux-arm64"
      sha256 "d039403643531f756bfc8c2df9745ee7d42da93038e61fce3b961533bdf80abe"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.1/matchblox-linux-amd64"
      sha256 "87fec0240d70fac0f3cb94f7523e1c68fc81769df1c1ea58a3c5b1bc0ce4dd5b"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
