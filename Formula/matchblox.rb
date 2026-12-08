# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.80.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.0/matchblox-darwin-arm64"
      sha256 "5b8c8e35ccc1cd8223c5edebef44024bc21f0186446b8b3310f74f42c04f44d2"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.0/matchblox-darwin-amd64"
      sha256 "662764aedb506e7a34b217fe11d7985ec4ae5ed2cbf1d898a5218f11d95b3540"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.0/matchblox-linux-arm64"
      sha256 "92b3d74b29f10a1b1133b84ed6a60d07e8a6648fba4f953f3304182eba7815cc"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.80.0/matchblox-linux-amd64"
      sha256 "3007967fc5dbee6438c165208514c56ae260c7f0af125a3093edc671d4b3fd6a"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
