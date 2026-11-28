# Homebrew formula for the enterplace CLI, for the tap eliransu/homebrew-tap (brew install eliransu/tap/enterplace).
# A template: the release workflow fills the @...@ fields with packaging/homebrew/render.sh and pushes the result to
# the tap as Formula/enterplace.rb. Do not edit the tap's copy by hand.
class Enterplace < Formula
  desc "Open source AI gateway built for governance"
  homepage "https://enterplace.dev"
  version "1.0.2"
  # The binary is the single Enterplace build: Apache-2.0 crates plus enterprise/ under its own license, which stays off
  # without a license key. Both license files are in the tarball.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.2/enterplace-1.0.2-0141c5741bcd-aarch64-apple-darwin.tar.gz"
      sha256 "430c8dd13d7215ba401681982fcae11931b80980d2808ab81c16cef3347ae1f3"
    end
    on_intel do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.2/enterplace-1.0.2-0141c5741bcd-x86_64-apple-darwin.tar.gz"
      sha256 "f933c53b51e2015f89d98afe8fad78cb4a3d15caf367b946b3d79a538f24b264"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.2/enterplace-1.0.2-0141c5741bcd-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a884ab1077b6a945077a9b8494b11f2ab8cfa262c031e6c612098362da3a8fda"
    end
    on_intel do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.2/enterplace-1.0.2-0141c5741bcd-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3076a2bea1b49f309b0c5e3fd6f037d4854bb759d682804dfb287603cd19d1c"
    end
  end

  def install
    bin.install "enterplace"
  end

  def caveats
    "Start the gateway with: enterplace start"
  end

  test do
    assert_match "enterplace #{version}", shell_output("#{bin}/enterplace version")
  end
end
