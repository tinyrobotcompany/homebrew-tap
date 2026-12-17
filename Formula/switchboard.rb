# Written by Switchboard's release workflow for v0.64.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.64.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.1/switchboard-0.64.1-macos-arm64.tar.gz"
      sha256 "cfb05d3a8a88e4ae4385c8252d27ddbdcb7a1732cfaa22f1e04ec78b73506eb0"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.1/switchboard-0.64.1-macos-x64.tar.gz"
      sha256 "31a7ee6ba49ad2b0ec2444121522ceb1b7a0f0a86a7257b2a9d9093ee2cdcc5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.1/switchboard-0.64.1-linux-arm64.tar.gz"
      sha256 "3e37f692b0727f62a5ee3033b1dacca0b5970956cae2315eff91d6a16148a7ee"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.1/switchboard-0.64.1-linux-x64.tar.gz"
      sha256 "40f17131738dd746e0164fde5be94bde2eac3ad1f5f3245627e75416cd75338a"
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
