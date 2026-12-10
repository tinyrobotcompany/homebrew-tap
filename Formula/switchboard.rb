# Written by Switchboard's release workflow for v0.29.2; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.29.2"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.2/switchboard-0.29.2-macos-arm64.tar.gz"
    sha256 "af52b614d5a27b5f0b7b43c79af357b3844365761ee9e64d1439ac0993fd3c26"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.2/switchboard-0.29.2-macos-x64.tar.gz"
    sha256 "c7a8a74fbad7840278ec895919de4e1596fb967dfdb78c7c01dc9ecb378e45ea"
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
