# Written by Switchboard's release workflow for v0.27.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.27.1"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.27.1/switchboard-0.27.1-macos-arm64.tar.gz"
    sha256 "bfa1fcbd756aad514a7eceeeb26da742fe32a18536a8af198044fca916e0e038"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.27.1/switchboard-0.27.1-macos-x64.tar.gz"
    sha256 "fb9ee2f416166041658e4721c290b5d6f846344f6417a5f1140b464a2b3664d4"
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
