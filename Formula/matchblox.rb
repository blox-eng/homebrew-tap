# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.79.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.1/matchblox-darwin-arm64"
      sha256 "a4e1fb54c57e8e3b92696319d3bdee938286b1579359b86e1343743ee597bd17"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.1/matchblox-darwin-amd64"
      sha256 "d6556f6a9e3c1bf0f91f4f8746f06b628150e8ee9b24ba2229c780596bf05525"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.1/matchblox-linux-arm64"
      sha256 "575745152709469ceb42590ea1485cfbab5bcbde77a184452ffed6b13a5c69c2"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.1/matchblox-linux-amd64"
      sha256 "01591d42808a0823bb2d9cbd332c603c11e045f3d7b406738305c78c9f7bdbd8"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
