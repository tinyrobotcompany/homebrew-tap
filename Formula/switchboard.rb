# Written by Switchboard's release workflow for v0.29.4; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.29.4"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.4/switchboard-0.29.4-macos-arm64.tar.gz"
    sha256 "50b23cf907620a72843bde0e38085d73baa7cd88400442b3e96c9f582ea93059"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.4/switchboard-0.29.4-macos-x64.tar.gz"
    sha256 "b35e18381fae204cbf0b6dcd7cd3e607669d5da195dc3e856c80f912c4eabca8"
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
