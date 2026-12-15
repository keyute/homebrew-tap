# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.9.2/kopi_0.9.2_darwin_arm64.tar.gz"
      sha256 "e9cfdf4cc13e6995c42d4d97f392feaff2fd0a64fd36151a4f8ec6f94c72008e"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.9.2/kopi_0.9.2_darwin_amd64.tar.gz"
      sha256 "5440d8707278c9fbb04f4e4a1a671682d1ae792f753ce591bfb6c59e6ca4a774"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.9.2/kopi_0.9.2_linux_arm64.tar.gz"
      sha256 "ef1fd43408f826c9c478a4bf87f3da5a61dbe029b8d665067488ccc5d0546b75"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.9.2/kopi_0.9.2_linux_amd64.tar.gz"
      sha256 "0a2cdf0d9c3fdf48711b39bce78d2512e6ea15feee263f2a6b8b19657e32cdc4"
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
