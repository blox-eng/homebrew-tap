# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.92.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.1/matchblox-darwin-arm64"
      sha256 "8f66dcdcad3b87f8e4b9bcfac3a2f4952b5cc37cbe8ffb177026ede93fda079b"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.1/matchblox-darwin-amd64"
      sha256 "b6b0c4ffe1df975bb95be438e28250a5121fa7816dce489dd5dc4255bb1fbe4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.1/matchblox-linux-arm64"
      sha256 "c6c50c27baa8521d69865161070e25b248e296154924ba543fb4a459c1648251"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.1/matchblox-linux-amd64"
      sha256 "28b21c617897e2138d0255284d48ca16f9b4446dd4057ea58f9de5b85b8e8453"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
