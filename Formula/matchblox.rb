# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.89.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.0/matchblox-darwin-arm64"
      sha256 "beb03a12811c75e002a2a27841f1abb3319f591373d49dfdfeba850e83ce349e"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.0/matchblox-darwin-amd64"
      sha256 "1d9f57e5de69a00b6545b368f078f65a3025c5163e95b2c81ab17d6bcfe45e68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.0/matchblox-linux-arm64"
      sha256 "811cd1fa3fed48b6cd9a413e8a887a6c88bcea1ef33726c63a76ecbdfb6c0ae1"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.0/matchblox-linux-amd64"
      sha256 "0b1ed4a2169b2646e7ccea510792f0c5717f95a54b69d9b099b4ef7f99f9c37e"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
