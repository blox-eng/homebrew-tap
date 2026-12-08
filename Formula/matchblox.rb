# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.80.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.1/matchblox-darwin-arm64"
      sha256 "25805603028d6cbad43cedf5077442ee49ddd80117c094e11b7e461185c57764"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.1/matchblox-darwin-amd64"
      sha256 "721a4117f6278eb4799785eb69b0a9ac40f23262d265cd65e1b7e318ba372079"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.1/matchblox-linux-arm64"
      sha256 "07ab80e5de671f673f2ffa21e1095cf5ee7bab3d6e2540332d318ee2d948f458"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.1/matchblox-linux-amd64"
      sha256 "634853c4865d1df736976628c2456227161849a18edf4f3a2757ca04b87cb85e"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
