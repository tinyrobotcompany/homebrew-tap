# Written by Switchboard's release workflow for v0.28.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.28.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.28.0/switchboard-0.28.0-macos-arm64.tar.gz"
    sha256 "1d5311f589e287e2e0505a944d006d10bdfaad6c5b89df694825bcc550d2461d"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.28.0/switchboard-0.28.0-macos-x64.tar.gz"
    sha256 "ed5fc5e686ae5d1c97d6b8cd4f3f103d0559c02865616d1fc05fb9db75e8eb8d"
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
