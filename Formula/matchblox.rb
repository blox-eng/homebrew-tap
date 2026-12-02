# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.74.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.1/matchblox-darwin-arm64"
      sha256 "59ea51affc2193c534b2e2b21053b58bcf29cc22ae9cb92fec37c90da708de39"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.1/matchblox-darwin-amd64"
      sha256 "83f56002d13b0d53e847af6db6019ab3f8219e8f8ca2ca186b55af422dadf838"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.1/matchblox-linux-arm64"
      sha256 "1c50ea64103b9805ac6170b59bb156983aa32a3a5e7508d1c9b9a7264d069d21"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.74.1/matchblox-linux-amd64"
      sha256 "7d999573d6ed623e36b88ed35cec5fec0711b8eb98f9b1503ff0a2b656c881ac"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
