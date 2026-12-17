# Written by Switchboard's release workflow for v0.62.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.62.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.1/switchboard-0.62.1-macos-arm64.tar.gz"
      sha256 "309ff87d6b19b93d05d137dc6fa852e3188b264b53f3c98a481cf2d51fd8c5a1"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.1/switchboard-0.62.1-macos-x64.tar.gz"
      sha256 "9d381156a4537df351e5ae0b98f95c18421915c83f27ecb1a7253366a4911d75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.1/switchboard-0.62.1-linux-arm64.tar.gz"
      sha256 "a5efb566aa5f156b55ad5bd5973add4dbf61e8338013ee5b4822d6ade3054866"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.1/switchboard-0.62.1-linux-x64.tar.gz"
      sha256 "b9e48775c5158ffa197d127753387d04c0d2e16ced38e0ca409a1a450a63cd61"
    end
  end

  def install
    # The archive's root holds bin/, libexec/ and share/ (scripts/package.sh).
    libexec.install "bin", "libexec", "share"
    # write_exec_script puts a launcher named after its target inside the folder it is called on: bin/switchboard.
    bin.write_exec_script libexec/"bin/switchboard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/switchboard --version")
  end
end
