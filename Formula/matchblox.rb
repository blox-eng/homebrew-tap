# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.91.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.91.0/matchblox-darwin-arm64"
      sha256 "16dbc243bdee27f5460ae3be203de26d7530b74bb992798dd03384589ef11992"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.91.0/matchblox-darwin-amd64"
      sha256 "6a6b42060c9370ae2f40552ca55b30967ea92fc93a0177d65435c33f39ee05c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.91.0/matchblox-linux-arm64"
      sha256 "f0902d7d49995dd0a2a294591c268e3c185df6dc2c2a2152dd9a54000f8c1906"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.91.0/matchblox-linux-amd64"
      sha256 "f374540da2556b02500e04fa90b45c2c486c56a1f6f03f10719526da6abe9bbe"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
