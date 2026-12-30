# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.4/kopi_0.11.4_darwin_arm64.tar.gz"
      sha256 "ec66e09c50709b9bfab2d362a3eaa5acee0154230fc0cd864015f8a48452c8a1"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.4/kopi_0.11.4_darwin_amd64.tar.gz"
      sha256 "d579c6d04579abf91db38ca8b55584e46f63ed14ddaca4077a91ae74cfaea0e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.4/kopi_0.11.4_linux_arm64.tar.gz"
      sha256 "5c10c5a40565cabde2a4f367b81c6766281a4001d7359a1c9aef4830b7a616a7"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.4/kopi_0.11.4_linux_amd64.tar.gz"
      sha256 "9c0aa42f796d2c72509935e4fc83110f61cf0c2427cef1f31dfde4b463003a5c"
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
