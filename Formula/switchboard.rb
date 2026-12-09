# Written by Switchboard's release workflow for v0.25.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.25.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.25.0/switchboard-0.25.0-macos-arm64.tar.gz"
    sha256 "accf6b5f8d66436ae4505a63c0ce32b9af5deb146cd11345737018d4c2c55ddb"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.25.0/switchboard-0.25.0-macos-x64.tar.gz"
    sha256 "4d7032f56fbb5c35901e0ff30acfb492a3046dfc50b8ed91252af5e7fdd5566c"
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
