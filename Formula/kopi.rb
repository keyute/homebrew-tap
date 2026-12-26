# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.10.0/kopi_0.10.0_darwin_arm64.tar.gz"
      sha256 "203b951c67d6052c98b0e20a381a85a84b1db1872008e2075e5d61ac060ceae1"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.10.0/kopi_0.10.0_darwin_amd64.tar.gz"
      sha256 "58b04fd74ea32afd48ac4ced9a6d1db2ff009348bd497a690aa11b8d5035f49d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.10.0/kopi_0.10.0_linux_arm64.tar.gz"
      sha256 "ede767d61b49f9d3f75787ad14ba0146522045556be9354b5105cf77859f647a"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.10.0/kopi_0.10.0_linux_amd64.tar.gz"
      sha256 "213d4e327d39b52af19606ef85490d820ceee2e8438ba7061810b118b309a22e"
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
