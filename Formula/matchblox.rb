# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.70.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.1/matchblox-darwin-arm64"
      sha256 "6618fd605f44624aa4dab82af6f158a3ec634f47178cab82ca3e837ae1c3e02b"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.1/matchblox-darwin-amd64"
      sha256 "6a76d2f84bd21f964ad9dfa17324c10bd84eb8c6b1d08decaf9467455f0cabd5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.1/matchblox-linux-arm64"
      sha256 "7dd6cab6d2c268f9596eda014a22070ab2a1aa47dd7eecce672ccea2c7ffc6be"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.1/matchblox-linux-amd64"
      sha256 "6692286413d184c13dc229f606385e5d54476222e83334285a74efba79866431"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
