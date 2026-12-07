# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.79.2. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.2/matchblox-darwin-arm64"
      sha256 "6bdf91a548d8d766cf6f89d7389d4da734df430b31ee8b2288cbd2d123159d77"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.2/matchblox-darwin-amd64"
      sha256 "e62e7720b3e4ba14fbfbb67b072b039d3cc6df8c7b50b09fe529f1a845812a66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.2/matchblox-linux-arm64"
      sha256 "5082c811b4b92a07e2f4559ba3fea7908bf668e97edfcb20ddf4cdacdecd98c7"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.2/matchblox-linux-amd64"
      sha256 "ac3449d296003bc39d64b7449300f9a3e66a2de516b4435f5caaab267b115a67"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
