# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.80.4. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.4/matchblox-darwin-arm64"
      sha256 "9f8086d14d984e0c0bf719ef70aada905144bbcd0ce3644982828c3bb680a2db"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.4/matchblox-darwin-amd64"
      sha256 "70bfb5a82492ed8a83813ec82fa573b0365a1572e88f0ca7b1a27d75d3a76889"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.4/matchblox-linux-arm64"
      sha256 "d7390d1a4fe10e14109688363dfb2d2547d7a928fae8d4c6420925ce17dfadc1"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.4/matchblox-linux-amd64"
      sha256 "dd76398e7330199a6bb6bfa1325512d1345ef9a158e7eaf3ab5067d0f307234d"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
