# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.72.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.1/matchblox-darwin-arm64"
      sha256 "2ac38d846ba3f5927d2e6d486e734b21163c83ea82fca17e6d519bea375a3e2e"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.1/matchblox-darwin-amd64"
      sha256 "19c55470feb8832a9cc9230580ee12c746e1300e566603181a98b3eda180d513"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.1/matchblox-linux-arm64"
      sha256 "a3359f158dbbb92c336144bdc5e8510e0a6f2dbe63202232df4f2109fc8bf5ac"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.1/matchblox-linux-amd64"
      sha256 "e41ef9c9cd4dee63c5f5f3030767ee51a69b3859fb3279ac639f77639db1b9cb"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
