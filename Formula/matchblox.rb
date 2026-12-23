# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.90.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.1/matchblox-darwin-arm64"
      sha256 "1906839cd4efe4adc8b02e58195a209ffdbb38df49156dfe4475ff5074cce978"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.1/matchblox-darwin-amd64"
      sha256 "b102836f987e6ded8f2c28d18bd633a6b121c0c179dbd12a6ae2b6e7b1011f1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.1/matchblox-linux-arm64"
      sha256 "66fa9cadcfe14af444f112627f8a1b6ca886b44e7cd097856fe0a85d128d61c2"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.90.1/matchblox-linux-amd64"
      sha256 "0c336ab8738e01d2307ac42affe7548839e38319af89abec262fa89ff447f4e5"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
