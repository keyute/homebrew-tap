# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.5.0/kopi_0.5.0_darwin_arm64.tar.gz"
      sha256 "e834340222e346db774f60ec0c4e86039eb24e8b27172cb1cdc336be3077e2d5"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.5.0/kopi_0.5.0_darwin_amd64.tar.gz"
      sha256 "c434aa6ccba0e36f7e15974b88674f710233f506f24004d3e2038affd61d4a6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.5.0/kopi_0.5.0_linux_arm64.tar.gz"
      sha256 "fb1b5d4b3fedcf3768189b9199d45c76de029d721288f8ff7c1bb8d93b153079"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.5.0/kopi_0.5.0_linux_amd64.tar.gz"
      sha256 "90cc79b106782bb45630ada22916739fba8ca973345dba13d4bd317f0e379d65"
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
