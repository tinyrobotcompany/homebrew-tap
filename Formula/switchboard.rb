# Written by Switchboard's release workflow for v0.31.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.31.1"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.31.1/switchboard-0.31.1-macos-arm64.tar.gz"
    sha256 "7ef9cb20c295de662e3b02145ead333918be49162315074b432d79a73af62a36"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.31.1/switchboard-0.31.1-macos-x64.tar.gz"
    sha256 "63c6ff7b1ea55b1691c0e283167e2dca1d5ef8d6cb544d1aa231013b2f166f14"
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
