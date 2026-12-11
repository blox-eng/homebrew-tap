# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.81.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.81.0/matchblox-darwin-arm64"
      sha256 "1ce7756145cc22e131f773adc06bb6c98e23de0bbd4ea52b603ba93a27149727"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.81.0/matchblox-darwin-amd64"
      sha256 "4f7d124f142f3b41005a8baac080cf65cfbb0b90ac774d04c2dc47bb7914ce92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.81.0/matchblox-linux-arm64"
      sha256 "a23600164c0d3fceb888e942ec5f33e5a273b39a85d62f71668d6fffd1243cba"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.81.0/matchblox-linux-amd64"
      sha256 "0a3639f97f3410de4931917d2ed73444e7540b6332031a7b20a389d6e497e940"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
