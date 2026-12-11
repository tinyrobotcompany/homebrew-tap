# Written by Switchboard's release workflow for v0.31.2; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.31.2"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.31.2/switchboard-0.31.2-macos-arm64.tar.gz"
    sha256 "25c95d63875c2ff83edf4b9c8821d2cd55135ff2ab9ba32549b5b77803ebf8d5"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.31.2/switchboard-0.31.2-macos-x64.tar.gz"
    sha256 "63f4c106f4377a72cc3f630a8c3eae6a069c62d24a46e9f67b189874365b04c5"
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
