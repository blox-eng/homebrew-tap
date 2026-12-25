# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.94.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.94.0/matchblox-darwin-arm64"
      sha256 "ec694058582ce6d9a2e7f740df004b9b741f63054cbbb9ca9febca7ada11e815"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.94.0/matchblox-darwin-amd64"
      sha256 "9e6dfc85c18a860d609af0398c7155b056710bea1d834dcc43260cfd971e58cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.94.0/matchblox-linux-arm64"
      sha256 "cba2fb5dcb150a4c436c67e57e5cce2c3d39baf16967fd5c90089dc2958e6e24"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.94.0/matchblox-linux-amd64"
      sha256 "11553f8d1bca8e3be0c4add5bca3921eba64ddf39e9b8ca9c5fddd704ad3f108"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
