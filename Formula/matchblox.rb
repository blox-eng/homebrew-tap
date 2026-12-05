# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.75.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.1/matchblox-darwin-arm64"
      sha256 "7879916d86dfc63a6fb28ee41b97c4964bcaf84440e20a1ce216c8ebb1f947f1"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.1/matchblox-darwin-amd64"
      sha256 "98e8664f6b2b57f7477cd71f1f40154c3935c9860d788010d76b685136bdd957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.1/matchblox-linux-arm64"
      sha256 "a0354db7383ef27c072297e7c3ef384b74c2405c6e1ee98b392c404d01dfc175"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.1/matchblox-linux-amd64"
      sha256 "c93ec45abb4b352587aecca33c915da6db302427d4cc79db70f7080a59a5f74e"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
