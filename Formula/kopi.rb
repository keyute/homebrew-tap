# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.8.1/kopi_0.8.1_darwin_arm64.tar.gz"
      sha256 "487eb4f69deb549a1f46d560405456c42085dd8b67040b153e169cb9776724cb"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.8.1/kopi_0.8.1_darwin_amd64.tar.gz"
      sha256 "b1638ec8754424dc3e8c8a7b17677da548cf185ede934812c73719e44171cbe8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.8.1/kopi_0.8.1_linux_arm64.tar.gz"
      sha256 "22d848a1e874078096b1a63d3e30b404269ef20eeb4d14bdf8bc4552cabcb22f"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.8.1/kopi_0.8.1_linux_amd64.tar.gz"
      sha256 "fb876bd5c238a01a7664b68e8d6ba8dbdba21db32eb335a2b9d88aa7cc1fa283"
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
