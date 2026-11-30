# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.72.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.0/matchblox-darwin-arm64"
      sha256 "13e0c814cea60026995a8225c933cad9c5ca35ee8708e781f0ddc708c71f1957"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.0/matchblox-darwin-amd64"
      sha256 "d3401beb1163fec4412f9f106657bf9d4dc843fa5da930ff7c143c34a27b1005"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.0/matchblox-linux-arm64"
      sha256 "9878b6cfbe76728a201414b85b6d889225f33d4047c84f067c54b282d9819415"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.72.0/matchblox-linux-amd64"
      sha256 "2b872c10008a771a08fd13c00203667d55df9d9d8df7b9d345e0e6f425b0d53a"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
