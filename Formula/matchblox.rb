# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.80.2. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.2/matchblox-darwin-arm64"
      sha256 "1c010a756840d91c677b3dbda03bb587f63314ec456bbef6087fbe7e448afbdc"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.2/matchblox-darwin-amd64"
      sha256 "7140645ffa4abd8614362c21a560380d799711de85a33ae81ac53d61ec0227e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.2/matchblox-linux-arm64"
      sha256 "382fcaf96e5141c7de45a6369f0282872547a34d91670c5cc9f6e9f326f9622b"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.2/matchblox-linux-amd64"
      sha256 "be54718888e9a3ee30dc5541b28320ac722b1a7a03dfb941bff1c9aae44b801d"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
