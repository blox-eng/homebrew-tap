# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.87.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.1/matchblox-darwin-arm64"
      sha256 "0128b121217846e70acb9ea74736b1d9a69a6a8521a02242e2a34e93f8903bfa"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.1/matchblox-darwin-amd64"
      sha256 "3fc18f072f3720d40b1b45cef6168b8ed675c182319c6a2c501b2e780fad5573"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.1/matchblox-linux-arm64"
      sha256 "ee22f69f5faf835bd16aaf1c4d6523a1a6572401370ccd6530b3a2d1d06b013a"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.1/matchblox-linux-amd64"
      sha256 "84dca767da48bcee2b6d85825387f3979fe9b48135d54773d662725e1c0fa240"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
