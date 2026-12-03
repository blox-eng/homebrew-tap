# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.74.4. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.4/matchblox-darwin-arm64"
      sha256 "863251677502be2bf4b1d8681ac4092016a961ccb56c6dffadcef0763c9692af"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.4/matchblox-darwin-amd64"
      sha256 "044bf6a1740cd82eb09fb5dd3ed29a7d92ab736f828645c49ca04dca5628eb43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.4/matchblox-linux-arm64"
      sha256 "d3ed99c307b25d8c7b0ca7a2808961ce47ca8da6cdd35c7cf9cb96072d36a1e1"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.4/matchblox-linux-amd64"
      sha256 "10c54955eb81f7200300d73a565b336ce62e190d6e825653ed3813ee6fbadc7d"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
