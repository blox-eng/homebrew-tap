# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.97.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.0/matchblox-darwin-arm64"
      sha256 "1895fdac46c2bd9b8174c9e6e8b440c28a8d5a1565d45dafd7a33a6d59e72bf5"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.0/matchblox-darwin-amd64"
      sha256 "964a16d1e59a9dbba566a3ee504d3d448dde8de5bc1e7c6c5a2723a64b9cba2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.0/matchblox-linux-arm64"
      sha256 "e2c6095602a0e5e5760d628c06fbac2093877aa820ff9ab44553a09b27309271"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.0/matchblox-linux-amd64"
      sha256 "b68e6e660390a33c19ba66e9cedd15ee6ab6def9411e216892ae0e1928defb99"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
