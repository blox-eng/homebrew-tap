# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.74.2. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.2/matchblox-darwin-arm64"
      sha256 "6d6ea52131ab1de1547de63581f77a5990a3f3a6b280773a4bd70cc619c717bd"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.2/matchblox-darwin-amd64"
      sha256 "ec691509be459958f1db1effb2d64eaf6f6c8253503c0e29d7972095e85fe56b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.2/matchblox-linux-arm64"
      sha256 "628392b3917780c9775983cce200d11cbce1895ea8b4d8a2635cc8ec31f4a6d5"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.2/matchblox-linux-amd64"
      sha256 "cc5530553a4e96ebc6970b8330fa0ef90c6f871878d344888a9835605b17e912"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
