# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.14.0/kopi_0.14.0_darwin_arm64.tar.gz"
      sha256 "c2d3d85bf09dd1ef52b6dc61d91e1d040c5b9c36cc6ec21978529c839ab98eb4"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.14.0/kopi_0.14.0_darwin_amd64.tar.gz"
      sha256 "9883939578aa548a132d08eff627983d6fd0cd22b52f63e06ef4cd97039f7a4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.14.0/kopi_0.14.0_linux_arm64.tar.gz"
      sha256 "b6992c4a4bb26c8b56ca26e50660c9da919f27089b8b073336b582b267e8d842"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.14.0/kopi_0.14.0_linux_amd64.tar.gz"
      sha256 "ba4293bdb6ec56ee10ac5bb643dda3da144b1c1020d36e0bab6b8e6875e9a072"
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
