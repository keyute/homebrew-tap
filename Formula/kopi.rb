# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.3/kopi_0.11.3_darwin_arm64.tar.gz"
      sha256 "4807b245366552546ff491eb81b0c5b641a697f0f6b1ecedc2ccc60b1470ceec"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.3/kopi_0.11.3_darwin_amd64.tar.gz"
      sha256 "2a86ec92265323a7c29cf2725129df078ca9791e0cd128bdec2006af81ff9efa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.3/kopi_0.11.3_linux_arm64.tar.gz"
      sha256 "a01bd4354e6f0537cea837485736cfaeb119793e413a388996a3114c12f67d82"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.3/kopi_0.11.3_linux_amd64.tar.gz"
      sha256 "7bb8678759645b59b07fe34803a6c6d4f1cae63017b13334397661fe8de8cc09"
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
