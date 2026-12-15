# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.9.1/kopi_0.9.1_darwin_arm64.tar.gz"
      sha256 "bbc0f70cc2ccc727d081197617845dea69fe4167fd33efa0729f5b1bd2b4ae5f"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.9.1/kopi_0.9.1_darwin_amd64.tar.gz"
      sha256 "51106aa195b74043dcd5982964e58ba2f36b233031820cf6bc36b0b92718f8fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.9.1/kopi_0.9.1_linux_arm64.tar.gz"
      sha256 "de1ae20b901de44a23d4824a0fc95e3f561cd92a7ea6a9d5b63b5443a9318bf4"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.9.1/kopi_0.9.1_linux_amd64.tar.gz"
      sha256 "0ced0f43aee9a9e801e8afc6641589a9ec1c8933b14669d6f0ce3288567c8cde"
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
