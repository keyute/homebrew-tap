# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.2/kopi_0.11.2_darwin_arm64.tar.gz"
      sha256 "12645bfd9d69c676912f3adea8f2d2ea06ff45f5f5711069ba789d0b5f73a97d"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.2/kopi_0.11.2_darwin_amd64.tar.gz"
      sha256 "feb03f3bd1fbff1145f3c6ee2bc4d92c53237c8330fb711458820fe728eb6443"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.2/kopi_0.11.2_linux_arm64.tar.gz"
      sha256 "482c6b53bddb00bc02de85fb7c724870b52d764a1903ce93c781b5a33dbec830"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.2/kopi_0.11.2_linux_amd64.tar.gz"
      sha256 "e9b7de9adeb1c679873afd2b72d767e023d9e2da13f8adf930a1697ecf1a903b"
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
