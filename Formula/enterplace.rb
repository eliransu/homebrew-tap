# Homebrew formula for the enterplace CLI, for the tap eliransu/homebrew-tap (brew install eliransu/tap/enterplace).
# A template: the release workflow fills the @...@ fields with packaging/homebrew/render.sh and pushes the result to
# the tap as Formula/enterplace.rb. Do not edit the tap's copy by hand.
class Enterplace < Formula
  desc "Open source AI gateway built for governance"
  homepage "https://enterplace.dev"
  version "1.0.3"
  # The binary is the single Enterplace build: Apache-2.0 crates plus enterprise/ under its own license, which stays off
  # without a license key. Both license files are in the tarball.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.3/enterplace-1.0.3-bba562dfb8cf-aarch64-apple-darwin.tar.gz"
      sha256 "229cce0249aed013b998abb740b8920d315036a84d3958e0bb24caf51e1060c9"
    end
    on_intel do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.3/enterplace-1.0.3-bba562dfb8cf-x86_64-apple-darwin.tar.gz"
      sha256 "96724d645830a70fcbb1d527d55cba0f45d01393082fa42fbc0d83120c2cbc8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.3/enterplace-1.0.3-bba562dfb8cf-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f3839aba9c1beb07538a60e5e9b694dc3d20a0db1c2c4ae766c280e5472cbf94"
    end
    on_intel do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.3/enterplace-1.0.3-bba562dfb8cf-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee17361ad8405ff498e61705d60742809153dfd7ae3ab0df0cb9ee70f604be43"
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
