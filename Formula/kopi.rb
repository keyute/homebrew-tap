# Generated from .github/homebrew/kopi.rb in keyute/kopi by its release workflow.
# Overwritten on every release; edit the template there.
class Kopi < Formula
  desc "Coding-agent CLI built on PiG"
  homepage "https://github.com/keyute/kopi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.5.1/kopi_0.5.1_darwin_arm64.tar.gz"
      sha256 "67f2a081cfe05e82977cd63618e7113479c3bd52203afea98f609adb2583bcb4"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.5.1/kopi_0.5.1_darwin_amd64.tar.gz"
      sha256 "f30d6df99401b4739edaf918235ffd59ee29f0a98f3be8571bbd61bc83094cbe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keyute/kopi/releases/download/v0.5.1/kopi_0.5.1_linux_arm64.tar.gz"
      sha256 "5d089d58b8631b616e09ddfe1f571bd90c78e8904b1037cc93aab775e031786c"
    else
      url "https://github.com/keyute/kopi/releases/download/v0.5.1/kopi_0.5.1_linux_amd64.tar.gz"
      sha256 "e1f4c595cce103f062bdc27a01663e06fde09fc8403bbf2a5a45f067f90d16fb"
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
