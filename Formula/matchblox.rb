# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.73.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.73.0/matchblox-darwin-arm64"
      sha256 "258e0d793b1988cf438566a6d9e6c7fd67277755f293c3fef038562ab6063a37"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.73.0/matchblox-darwin-amd64"
      sha256 "087b764b70e4459769fad32e4a43d036f7ddc27f9afac95a06737815e2b40aa7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.73.0/matchblox-linux-arm64"
      sha256 "44138847a46fee9e36d91530af771a0614c13a736fa8055dbb47b9cd799be332"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.73.0/matchblox-linux-amd64"
      sha256 "cb362215507ccd1fee5a2b6e0f0326f37491f06e3a31d810f74f9e7194490a73"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
