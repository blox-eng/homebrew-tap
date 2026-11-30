# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.71.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.1/matchblox-darwin-arm64"
      sha256 "656d2c7c4a69794536b966bba73547f684ce50a75a6d6d8f906855dffa904c40"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.1/matchblox-darwin-amd64"
      sha256 "87433757ca13bfbba1bfc8d52e4f02f370211f55b05de11dd393b41409a9938d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.1/matchblox-linux-arm64"
      sha256 "ece1799f7350526b706953a5e26ebda7ceed184e8976d087a073eeb67027452a"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.1/matchblox-linux-amd64"
      sha256 "909ced142b1dec491f3c0f1f9c1accecd4815419b645094456310cd8c4348b0a"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
