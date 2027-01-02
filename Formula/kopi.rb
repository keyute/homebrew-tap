# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.15.0/kopi_0.15.0_darwin_arm64.tar.gz"
      sha256 "e78ecd8a4e917c07bea9d605f92207f2d3a47e62887247260d3d20d5f2987ceb"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.15.0/kopi_0.15.0_darwin_amd64.tar.gz"
      sha256 "561e683b83390723af759dac47e63f7efd47df55beabf118543bf308eb2e5686"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.15.0/kopi_0.15.0_linux_arm64.tar.gz"
      sha256 "d6a999e1be2759f24721e4b00ca0f189ac2227edb978e5d55d1ebb64526fe564"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.15.0/kopi_0.15.0_linux_amd64.tar.gz"
      sha256 "28b2ed85f2c823faf7a264f9bf7d20005aeacc8a33ee652cd928759651e85901"
    end
  end

  def install
    bin.install "kopi"
    prefix.install "third_party"
    generate_completions_from_executable(bin/"kopi", shell_parameter_format: :cobra)
  end

  test do
    assert_match "kopi v#{version}", shell_output("#{bin}/kopi version")
  end
end
