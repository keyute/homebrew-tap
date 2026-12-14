# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.9.0/kopi_0.9.0_darwin_arm64.tar.gz"
      sha256 "8fb841a8669cd7f6c6b0aa110da0b78ceccf7ff699057f10d0f06ba6436db467"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.9.0/kopi_0.9.0_darwin_amd64.tar.gz"
      sha256 "1bb47bb901d91319e4853ed561d64f7f2ca34fab4c7e5f5165e5608ea651116d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.9.0/kopi_0.9.0_linux_arm64.tar.gz"
      sha256 "56a13a3dc8a8e8ce00b8b4d998f1267543b6b797b6b2bc2eb445f82dad7fbc00"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.9.0/kopi_0.9.0_linux_amd64.tar.gz"
      sha256 "133184c97dc73953ab8c72c409f2e12965e10ab97435512e07d6d80410fdb2e6"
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
