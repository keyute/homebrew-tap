# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.13.0/kopi_0.13.0_darwin_arm64.tar.gz"
      sha256 "0db15ac4c0fb2aa00faa563db4071be5544d77290e73f7c524e096f53dc05d21"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.13.0/kopi_0.13.0_darwin_amd64.tar.gz"
      sha256 "b3625fb18c2fb78a705d82e659a5e6b3eaca16c69a5d14b80fb4cc18a89d9d28"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.13.0/kopi_0.13.0_linux_arm64.tar.gz"
      sha256 "c72bfc3167cd84d112d029809623c1e705823655402c0cfed889b787d4cb35ff"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.13.0/kopi_0.13.0_linux_amd64.tar.gz"
      sha256 "c4d7b0aa75ab32eeaf10852500ba2f6387948e88bfe3acf344a800c2c319b6c1"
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
