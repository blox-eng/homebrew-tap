# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.82.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.82.0/matchblox-darwin-arm64"
      sha256 "d6b70fe3192a14d20204ab9e5b3622de846bd6772ef8e04328ee77ac732e7207"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.82.0/matchblox-darwin-amd64"
      sha256 "a5fe6a7f72c2f23fe2f0b29b81e955909ea31c275132e40a4a600e61a61cd8ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.82.0/matchblox-linux-arm64"
      sha256 "e7e659eb00a0a2432b8f4883c8f3653f3c1d07ad9aa79fd43208d006052ba68d"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.82.0/matchblox-linux-amd64"
      sha256 "876b022d1054edaddf159e502444efcfd4e4329b4c6f4e92fbd82215ad8dc078"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
