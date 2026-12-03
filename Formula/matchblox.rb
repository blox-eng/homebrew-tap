# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.74.3. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.3/matchblox-darwin-arm64"
      sha256 "a06f5025785764518bb0288bc5faf55fdf409aa3e4d3644c22170405612f0bae"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.3/matchblox-darwin-amd64"
      sha256 "15d9f85d43265a5f0dd08a7fe29850ec30ac5ce2dd0d57bc4de048a6e6b21e48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.3/matchblox-linux-arm64"
      sha256 "42ec4caf5ba16b4c62e3243434d6b03e14e621299befa6e98312b268d297a74d"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.3/matchblox-linux-amd64"
      sha256 "304ed8007993d643cda82707e2190deb91a7d8694b5f4d5ac52c77596452d857"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
