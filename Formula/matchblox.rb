# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.71.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.0/matchblox-darwin-arm64"
      sha256 "dca345b40fbf007255054bb8bfce25de3608d4aaaac78a7d077a116d17e3cbf0"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.0/matchblox-darwin-amd64"
      sha256 "066888767ece8885dc206e8cbf8fb56e20cdb8b9daa3ae2e791d1aa8395a7369"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.0/matchblox-linux-arm64"
      sha256 "b471c5f317d134a66bf4d813ed563e8859336701f729bcd728d516fe9fc03bb7"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.71.0/matchblox-linux-amd64"
      sha256 "83053739eaac65ad8563e7bf82429cf0fa2cddb4569d9a40fe37f24a833d96ea"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
