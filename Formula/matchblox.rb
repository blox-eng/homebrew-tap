# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.75.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.0/matchblox-darwin-arm64"
      sha256 "104201d4f04250055d35eb403d07f09c240b21d96b3328c979508e88f33c3540"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.0/matchblox-darwin-amd64"
      sha256 "ff898c516daff8d67776469f1eb8c501174a996277e4fbcc13e5208bba7c0a4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.0/matchblox-linux-arm64"
      sha256 "548d6c4a32d5f70afc6383372791d76fc072fa331b3b9aa30fee881c4d58f900"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.75.0/matchblox-linux-amd64"
      sha256 "37552ea5bb84663a363d9acb721dd794530428896d48052459df1a28ba26dd3e"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
