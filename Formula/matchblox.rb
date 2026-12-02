# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.74.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.0/matchblox-darwin-arm64"
      sha256 "902c94f20bbe720e098f0c70984756617980014fc02345bc3dc98cfed752953e"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.0/matchblox-darwin-amd64"
      sha256 "a7ef13886a891ebace6e0a0fb682563f617cc3a50ee7bef77c8f29ec779af640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.0/matchblox-linux-arm64"
      sha256 "3e054a377b62b57b0f0f6f93ca587440d601c29d323943fde05f5bbf32661ebd"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.0/matchblox-linux-amd64"
      sha256 "f6db19c1954c08a16ca1e6369068f6b7c0bba81cbdbbf91a5c33a80c9ed96bbc"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
