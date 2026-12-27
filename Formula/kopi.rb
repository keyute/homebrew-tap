# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.0/kopi_0.11.0_darwin_arm64.tar.gz"
      sha256 "2215807daf080c8695d3f9f92e5498dba6e98fbe3b5294bd54c9681cb0fc156a"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.0/kopi_0.11.0_darwin_amd64.tar.gz"
      sha256 "3322ca5713a81978a35a2efdbc62252f1d9f562cdaad5fc20a71e36ae422b22c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.11.0/kopi_0.11.0_linux_arm64.tar.gz"
      sha256 "9b668262916a24176502081ddae75feb9ab63ce5d63475ada46556cf1ad5ff74"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.11.0/kopi_0.11.0_linux_amd64.tar.gz"
      sha256 "812eeddfc3962e2ff3c9a45475e37b8c71c9b7fc8c91a78201a5729b1acccdd2"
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
