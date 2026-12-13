# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.85.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.85.0/matchblox-darwin-arm64"
      sha256 "e616d06f2f8e42ae63ba34bb64e45a6a3a6acfb4f902575e03a9d30825d4dbef"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.85.0/matchblox-darwin-amd64"
      sha256 "e862c28cad86aaae795ed03a1de8891d00f8ea0a126d84820fa3fbe4e1fb2187"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.85.0/matchblox-linux-arm64"
      sha256 "67fee7edfcb03c3cd463d00d01c7fa914e8bdc1840cccb1b5e6cd1e5c5af9438"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.85.0/matchblox-linux-amd64"
      sha256 "92f06a31801ecd6c16c133f3b8980924c31927780e576612fc8e2ecb2cc2345e"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
