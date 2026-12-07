# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.6.0/kopi_0.6.0_darwin_arm64.tar.gz"
      sha256 "f33170316642005f97d59da072761278a96595834909de701801e5910aee4e43"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.6.0/kopi_0.6.0_darwin_amd64.tar.gz"
      sha256 "bfcde8e1b74fe11a80394ff20c9ec14fb4e108bd58dca6da337959182ac4ea70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.6.0/kopi_0.6.0_linux_arm64.tar.gz"
      sha256 "433f169da12bf6eec1200874c29dafb64c4389c77bc80410ce246f2a46dd10d8"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.6.0/kopi_0.6.0_linux_amd64.tar.gz"
      sha256 "a0b876c25272a6e60d56d4ad5183470cb30039e7d860502aaef3f2610716663d"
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
