# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.93.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.93.0/matchblox-darwin-arm64"
      sha256 "73aea8fe894ab6b379f6582848ee66e2234c458ca1b06f2eac2fd2133f55a1f9"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.93.0/matchblox-darwin-amd64"
      sha256 "1876d6e81a8581ccf7a6bb23261d3aa0eb43bb447d9f9631a786b016c6a59b44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.93.0/matchblox-linux-arm64"
      sha256 "fa5612a29e5525739818b7a0276dbedb8ef52417d5508a21d746c3b0ddaaed11"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.93.0/matchblox-linux-amd64"
      sha256 "417b032fb36404e584473a4d452c7f779cdcf45eb7ad39e61f00638e03851efe"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
