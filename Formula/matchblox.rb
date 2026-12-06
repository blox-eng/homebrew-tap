# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.78.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.78.0/matchblox-darwin-arm64"
      sha256 "4af040df4008c6a51d1ccb12bcf47faf164e3cf67cd7b2cb57c73bc01d8bd044"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.78.0/matchblox-darwin-amd64"
      sha256 "e977adaf72bbc508905a800fd1796251287152373c9e81250f16a8c48b125382"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.78.0/matchblox-linux-arm64"
      sha256 "e6092d223305d1be396fa61581c4d796a9521c5b936eaeb37a5b2c8b7c1ab06e"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.78.0/matchblox-linux-amd64"
      sha256 "c51123f21d986a425cb84d67d4ab0e11b41399c9f878977f27f58a8a0b8abb68"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
