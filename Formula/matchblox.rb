# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.70.2. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.2/matchblox-darwin-arm64"
      sha256 "14e79717b4c5ae16cc5520c3b694e72abfc6bc15867bd6904f177599d867ae9b"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.2/matchblox-darwin-amd64"
      sha256 "de0ffff6f2177f009e6e344c6c4871e3ea8b2b81ed17791d6075734423d319e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.2/matchblox-linux-arm64"
      sha256 "1d7b372c872f6a9ea3ea4d6824dd1edcf642df28b526b58fef9fa99aabcbfcba"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.70.2/matchblox-linux-amd64"
      sha256 "fe7340631b63b457117b7db33bad5f42e8c0b31624a08bcf50d7a46f8277153a"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
