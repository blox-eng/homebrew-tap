# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.86.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.86.0/matchblox-darwin-arm64"
      sha256 "1cb15a83ea3c6fe49372cc0a5cb87dae54323453cbcc754dc8a2a30cb00b0e0f"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.86.0/matchblox-darwin-amd64"
      sha256 "a3861e47913d7edc893b5f1541e26d11f4e02236303a3924ab585c57248be2f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.86.0/matchblox-linux-arm64"
      sha256 "9bca0946438787d9cd3926deae1337e1f5a20ab30338a29f115df2d10dda31b6"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.86.0/matchblox-linux-amd64"
      sha256 "2e2b7adb48b2aad1f03cb030deeb0028727f1c4bf8f352371ad5514f713e0e0d"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
