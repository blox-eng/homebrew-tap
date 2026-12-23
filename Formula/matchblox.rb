# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.90.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.0/matchblox-darwin-arm64"
      sha256 "0ce51804ee038058d89d112776845016c48d4e29f24b5529d5959c50bbed4d9b"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.0/matchblox-darwin-amd64"
      sha256 "e1f41b56082378203cc101a42ff9d961d5978103d4c95bddcb70710652b9f15c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.0/matchblox-linux-arm64"
      sha256 "aa111b0ec786c43752fa17f66861385001f93caf886e70163c9c9baf7bff280d"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.0/matchblox-linux-amd64"
      sha256 "d827ace34b9f69f63f9fda8fddad36d10add3d3f7215c0a8af06d56b8cf00223"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
