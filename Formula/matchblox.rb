# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.92.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.0/matchblox-darwin-arm64"
      sha256 "7cdf8cc07e9d5030ea3c39e3d173845f036fe91dac3d9da235685ea3212abe7a"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.0/matchblox-darwin-amd64"
      sha256 "0155d5ddfbb173030c479f03aa79f180b51a432dbcdda3b9bba6965cabad2ed3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.0/matchblox-linux-arm64"
      sha256 "c0e4dfb4ffe3303af892ba1c9aeb99d7183c867a67de6b85d612413735bb864b"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.92.0/matchblox-linux-amd64"
      sha256 "4908482c281c017e963b4cb5d5f15e9c0af68c0a0d33a4990796183a2d30477f"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
