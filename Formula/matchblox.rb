# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.80.3. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.3/matchblox-darwin-arm64"
      sha256 "6333aba66e8e59ae1a3f49a6d6448945582a0a06a6639e6813df45eee92e3167"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.3/matchblox-darwin-amd64"
      sha256 "e86dbac36c3b47ef37608b7fbd488edd78526643a7f6b425ff4415767256cef1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.3/matchblox-linux-arm64"
      sha256 "7939043dc89f31cfd95fc245bda4f4eabfad562fc3d7c0b05571694cfb0d0e56"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.3/matchblox-linux-amd64"
      sha256 "9d01a4598392e6e7423cc3c90b412ebdd871065ba61b507a20a00ac417eabee0"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
