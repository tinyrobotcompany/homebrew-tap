# Written by Switchboard's release workflow for v0.29.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.29.1"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.1/switchboard-0.29.1-macos-arm64.tar.gz"
    sha256 "d71c8d491519d191b8f105449198e2cfcbbb52a5fb1246a140d6371c89e0dd4d"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.1/switchboard-0.29.1-macos-x64.tar.gz"
    sha256 "a7b18e6729786c2c0fdfa02ed2920a059876d036a1c7b30c88f48135024f7b6a"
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
