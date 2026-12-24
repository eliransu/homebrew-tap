# Homebrew formula for the enterplace CLI, for the tap eliransu/homebrew-tap (brew install eliransu/tap/enterplace).
# A template: the release workflow fills the @...@ fields with packaging/homebrew/render.sh and pushes the result to
# the tap as Formula/enterplace.rb. Do not edit the tap's copy by hand.
class Enterplace < Formula
  desc "Open source AI gateway built for governance"
  homepage "https://enterplace.dev"
  version "1.0.4"
  # The binary is the single Enterplace build: Apache-2.0 crates plus enterprise/ under its own license, which stays off
  # without a license key. Both license files are in the tarball.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.4/enterplace-1.0.4-590567a68b7e-aarch64-apple-darwin.tar.gz"
      sha256 "7c6eba4194da8979710b20c0ef94e53dc2011a37d433838c7fac04242f4f3fda"
    end
    on_intel do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.4/enterplace-1.0.4-590567a68b7e-x86_64-apple-darwin.tar.gz"
      sha256 "f94c595017ae70824c2d360d189549d9f49140bd145fe22656d692d90f8ad445"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.4/enterplace-1.0.4-590567a68b7e-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9a77fb68416c1c1d1c724e8c373e0404f29799633430a51a619aa88ec1f02b0d"
    end
    on_intel do
      url "https://github.com/eliransu/enterplace/releases/download/v1.0.4/enterplace-1.0.4-590567a68b7e-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0761e261708d1f96959abd22b31b722dc11921d59eea4eb8260dbbb9e7adac37"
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
