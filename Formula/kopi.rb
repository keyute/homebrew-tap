# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.12.0/kopi_0.12.0_darwin_arm64.tar.gz"
      sha256 "465a0378ac7cab49dff3054dda9811646024baf69755f9c26b7838373836cf88"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.12.0/kopi_0.12.0_darwin_amd64.tar.gz"
      sha256 "c93297cf06581fc46c3dee2a09a1804199c29d585db9ba81f843a5401161c592"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.12.0/kopi_0.12.0_linux_arm64.tar.gz"
      sha256 "ddc5fc6a6b7a8ef38aafa77be65364ae149b3041b0e34066d0146cb31678c178"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.12.0/kopi_0.12.0_linux_amd64.tar.gz"
      sha256 "354ff432a06e4d7edfbb4b405533ae635044dfc5754b5871ac2eb1a3f8ceb36a"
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
