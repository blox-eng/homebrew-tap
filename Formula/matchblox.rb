# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.96.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.96.0/matchblox-darwin-arm64"
      sha256 "e90c75b799549d6ae132b7a6291dbe1b4c7302663219b99e5a2ec07d4fadc70d"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.96.0/matchblox-darwin-amd64"
      sha256 "73201bba786403a6de44e9577524aef6990d9fa37bccb8e88f23032c90d5cf7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.96.0/matchblox-linux-arm64"
      sha256 "e3ecf52ab48181750f52c14a4b98acb855c550dd96bab1b2283a3b6067193ff4"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.96.0/matchblox-linux-amd64"
      sha256 "5a390edb0b05333fc09896441a0dd47fd557039c697e1bc46b8dd7350b64cf26"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
