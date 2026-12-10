# Written by Switchboard's release workflow for v0.28.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.28.1"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.28.1/switchboard-0.28.1-macos-arm64.tar.gz"
    sha256 "30889c4d46eff9205e879ba2c2e3b684562fd0092eb6b8b39330ca03fa4cb359"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.28.1/switchboard-0.28.1-macos-x64.tar.gz"
    sha256 "01b9bfe0dfe340c46e49a07e2d60fc03fe132cd130b7de7038d322f1aa169111"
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
