# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.10.1/kopi_0.10.1_darwin_arm64.tar.gz"
      sha256 "26591320f68ecaeb51d079ec579fe37cd78cd6c2b18a99b986fe8fac15324640"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.10.1/kopi_0.10.1_darwin_amd64.tar.gz"
      sha256 "07a5f8412e035fb9b0f20a780f0dcd28634d9a7f39f4c9acbc31f99b39b641cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.10.1/kopi_0.10.1_linux_arm64.tar.gz"
      sha256 "af27a692ac8929748679a6863a428a2dc52e644a768c7968e4aec829cbbf1eb0"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.10.1/kopi_0.10.1_linux_amd64.tar.gz"
      sha256 "22ade8b74de645c3e32e614bbee388f8118987942399fc29d4ef0cfb76b15ae7"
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
