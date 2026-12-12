# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.83.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.1/matchblox-darwin-arm64"
      sha256 "6b84222cb1677949fa4e7cd58afc849f6667f6c236ad9c6b0be906127ed896e1"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.1/matchblox-darwin-amd64"
      sha256 "4d0b5572ba4eb3f93caed269a8a9c92f78bcee9ecefeb550aa4d7ad6f3e71a30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.1/matchblox-linux-arm64"
      sha256 "11464f844d351972f61100ac425398dd63e0449ef2c463d165d3bb0a2d838227"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.83.1/matchblox-linux-amd64"
      sha256 "33a9389c06de13610442563067acad6ebf1c25fb55b5c6bd4d461f36d5a7c9a0"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
