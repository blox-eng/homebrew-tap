# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.84.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.84.0/matchblox-darwin-arm64"
      sha256 "3723c19bdd878037c1d7a4b61a3a65d7ec97cbb98bf089a4b2ee59ec5f09cf6e"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.84.0/matchblox-darwin-amd64"
      sha256 "445e99326a4e7bc39da258ef6e145796540b4511171427a90eb5a66d02741062"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.84.0/matchblox-linux-arm64"
      sha256 "862ad9e61414c3bf35bf8ebf0dc35538524f4604ac38ee41795525f1253585a9"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.84.0/matchblox-linux-amd64"
      sha256 "61b44dac265554c3b050a3255afc88b1fc7a443560d697f487d677c04bf9bfcf"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
