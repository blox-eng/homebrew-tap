# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.71.2. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.2/matchblox-darwin-arm64"
      sha256 "1564a78315083c906edced4b9b86e6527e2d414330057daa3e1ef37c00a41735"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.2/matchblox-darwin-amd64"
      sha256 "3c4a3012dfcbb0e1284456f6265d41f0f637dcd15824b64084028440b49680a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.2/matchblox-linux-arm64"
      sha256 "279855084f932652bc5a477b97b0176e8b75f6bb5addcf28fdea25616f5270e7"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.2/matchblox-linux-amd64"
      sha256 "53e1d1c0098c4643e0ca35648f1176c75c181ae28c1a4de859b0ca04e13de753"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
