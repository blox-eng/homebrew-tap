# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.88.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.88.0/matchblox-darwin-arm64"
      sha256 "6b823f0f22285e0c59f74d0b2812eeebf11aac6b1f6a1ebb8fcc4976e10e54ca"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.88.0/matchblox-darwin-amd64"
      sha256 "8f9a78ec5bcdfaabe1d4331f73cae68775a0e54db39d4a68e3a4671eaa51c2b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.88.0/matchblox-linux-arm64"
      sha256 "8a80ddd5e4e5cfa282b6e78365563dd9cbb378e6395454dbe92090434275e8e9"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.88.0/matchblox-linux-amd64"
      sha256 "78df98ec313782613697a478c703d4b95f437bde5fcd660896ffd68ed4de7eb3"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
