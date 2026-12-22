# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.89.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.1/matchblox-darwin-arm64"
      sha256 "92d26265c516fc42097b11a4fbad0d1fb40c202f8308cc06cc6e4aaf8affb1a4"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.1/matchblox-darwin-amd64"
      sha256 "88298a17fddd6c0e0c7d904d7e3010d92d653a881444206fac26fb9c0cee3d71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.1/matchblox-linux-arm64"
      sha256 "7af96c96d65936276bc9f6e328ea717ce8dc48f7110e33b3c76c4f7aa8ef6f7a"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.89.1/matchblox-linux-amd64"
      sha256 "335f619f3372bceac068c9ea44d99da106c049d738c802cc37b661580c62a04c"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
