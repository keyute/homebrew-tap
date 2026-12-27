# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.10.2/kopi_0.10.2_darwin_arm64.tar.gz"
      sha256 "ac17fd842ad8f49902521b5698cb0af161de3bdd733ab1e4bc11fa7564f3ca85"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.10.2/kopi_0.10.2_darwin_amd64.tar.gz"
      sha256 "07ef9fe4bee32418a77d4e1c6e8f5dd368ba2a5e8e9287ef17ca486c5a8f2589"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.10.2/kopi_0.10.2_linux_arm64.tar.gz"
      sha256 "ac029923889433c8ee790e8c82eb80beec829a5ad555e11c57bdb513ad9c2eb0"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.10.2/kopi_0.10.2_linux_amd64.tar.gz"
      sha256 "9bb66904a3d17382e9e19cd0ad2235e2a401df34023a81144be3bf0f4f8107db"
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
