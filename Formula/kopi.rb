# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.4.0/kopi_0.4.0_darwin_arm64.tar.gz"
      sha256 "5cfffb8962d3e7c6f15a0f5df63c410ba24f3941139d497156cef348adba3ac3"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.4.0/kopi_0.4.0_darwin_amd64.tar.gz"
      sha256 "e6d0c251a9ac623ec72603067aeb1830588a708f4fd597e4acd78d7fa71d3f57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.4.0/kopi_0.4.0_linux_arm64.tar.gz"
      sha256 "8add7b6f577e611716f229c7c2639505954cd7cd86b685e205dcfd9cdb23996b"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.4.0/kopi_0.4.0_linux_amd64.tar.gz"
      sha256 "9c37e807a978807ea5740853927a19657c4fe6f4265f055c95a17869a83779e3"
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
