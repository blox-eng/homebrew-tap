# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.79.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.0/matchblox-darwin-arm64"
      sha256 "244a09f29a832d9b9615f63fb1d370eebf460cf76084015936976105bed63544"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.0/matchblox-darwin-amd64"
      sha256 "f750dce632032093651700b102df5ec9b28b6d5662850f04b5a8b4a01614dae8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.0/matchblox-linux-arm64"
      sha256 "4205cba2a9355fe105b50d9e9249e29f71e10bddc44f2091fbcc13322113dcd5"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.0/matchblox-linux-amd64"
      sha256 "7312cbf99357d42f8e45302ab25634e2e20b988ba0c4e04941181dbf026e4f1e"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
