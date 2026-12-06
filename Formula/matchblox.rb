# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.76.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.76.0/matchblox-darwin-arm64"
      sha256 "1bd491819d0107e18d69c7d86f64f6fa94dbae7562932074111226abdd6dc035"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.76.0/matchblox-darwin-amd64"
      sha256 "1f01a102df8e29c42d2ef72d1ffbb2a68d0ccfcf7bef4284ee679dbaea382c84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.76.0/matchblox-linux-arm64"
      sha256 "7604375d8ecc103b790b9200701c1cf10ce2e6a77c7b1e6d03bcd05b814ea999"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.76.0/matchblox-linux-amd64"
      sha256 "16565fa253add17d1f954478fe58a2128f7810bb33ee950818237d7c8a515495"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
