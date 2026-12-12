# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.7.0/kopi_0.7.0_darwin_arm64.tar.gz"
      sha256 "81a0227fb9d734545d02b91b48cfed2468e995c54f399be97d328db7d5be12c0"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.7.0/kopi_0.7.0_darwin_amd64.tar.gz"
      sha256 "ac3117a79371f1ae40f3edab236b2497cc31f7d67f7d4db7c660a14c4a5f7457"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.7.0/kopi_0.7.0_linux_arm64.tar.gz"
      sha256 "186530e101b915420aa52d62e33772d06f2f92cc23734dd68560e0de645ce507"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.7.0/kopi_0.7.0_linux_amd64.tar.gz"
      sha256 "387392117029705ae35f9fffd0041cb4a47eb9ce107292b8e4f20634e1d7325d"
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
