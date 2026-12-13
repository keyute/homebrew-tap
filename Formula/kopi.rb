# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.8.0/kopi_0.8.0_darwin_arm64.tar.gz"
      sha256 "80db6f6e41522b9031129b3b63e6e80bfa0f9c5c3b4c4da8ef27c11c7e576223"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.8.0/kopi_0.8.0_darwin_amd64.tar.gz"
      sha256 "87fc3d029225c992c67dc7927df4904aa4b941f3ab6dfe43fda2ea995296cc63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.8.0/kopi_0.8.0_linux_arm64.tar.gz"
      sha256 "f9a593b12999d31faa21ca547e33253ca3a76b3d2696e6f10ed97939305eca76"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.8.0/kopi_0.8.0_linux_amd64.tar.gz"
      sha256 "388b18c1c42d1993f421537a74d9cf38743f60ae8831e7ff4da29781b00ab83d"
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
