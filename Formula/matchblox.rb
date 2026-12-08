# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.79.3. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.3/matchblox-darwin-arm64"
      sha256 "a145b9d820d7366b10ffc2a890af519b425aefb3086115c37b697cd570731f29"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.3/matchblox-darwin-amd64"
      sha256 "2fde0ef2a6a410f2e0767e6a60bd25e3899f42369689da68295ca520a280f6d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.3/matchblox-linux-arm64"
      sha256 "32a8a62e2fb7a17c8c65c5caac51e47d2642e37314871a2cc9e363100567c697"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.3/matchblox-linux-amd64"
      sha256 "700e80577e06bb9114317de19971c4c25b926ab2abb6f4e0bf3f71757cf3c850"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
