# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.1/kopi_0.11.1_darwin_arm64.tar.gz"
      sha256 "2cf3aca01bab4f98fb13f33a05e7e8bce7cccae0730e47d45b7cc42db32158b2"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.1/kopi_0.11.1_darwin_amd64.tar.gz"
      sha256 "daf4f75bd1b365d70a7156f1a9e2e729da8b824ceb3d3c0710b0293887f14df4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.1/kopi_0.11.1_linux_arm64.tar.gz"
      sha256 "849b9a3b190f695aa02021df24bb492a021fa0ed699cf9f0e28b27f058c33bbe"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.1/kopi_0.11.1_linux_amd64.tar.gz"
      sha256 "1a96b4df1dd3c68eab94d4642d80f26e9e8fd215e0aa925967dd1bb3a8c6e985"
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
