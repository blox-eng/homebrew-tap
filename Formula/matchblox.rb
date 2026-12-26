# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.95.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.0/matchblox-darwin-arm64"
      sha256 "cdaf4a2812128dca461c518fa8fb193c0ea68de0ccdf8e3b7e161db46623cf53"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.0/matchblox-darwin-amd64"
      sha256 "fb969721d99847a0a77f9ac4d5cc13e48597ccdb5baa7023d14676a904b0f1f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.0/matchblox-linux-arm64"
      sha256 "37f628f71be6ea2ba60875c54c343bde9341a28c462bdf33f7b6610d3797721c"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.95.0/matchblox-linux-amd64"
      sha256 "8faad5197454802a83ebb5b70bde8cb766ba737025afedc3c7128800dcc15067"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
