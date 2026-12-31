# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.5/kopi_0.11.5_darwin_arm64.tar.gz"
      sha256 "2d6a8afd8a197be90361bb0bef2766844e05d0c78b511799739f2446a3223b3a"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.5/kopi_0.11.5_darwin_amd64.tar.gz"
      sha256 "58099e61b7204602ed9ec58cd89c17404bce0aeba93b1144d842ffe5caf98943"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.5/kopi_0.11.5_linux_arm64.tar.gz"
      sha256 "722a06e1b4b02f60253787f3edb79a04c949be704fe6d1b1e424e3dca3e5d561"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.5/kopi_0.11.5_linux_amd64.tar.gz"
      sha256 "7a265f72cdbf5c54c1affec8aa0f739db14a581f160458264de320af12e858f7"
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
