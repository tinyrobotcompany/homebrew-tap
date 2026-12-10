# Written by Switchboard's release workflow for v0.31.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.31.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.31.0/switchboard-0.31.0-macos-arm64.tar.gz"
    sha256 "cb9b6f16416b1ca44e8022b7e331785f109c50cce681e7bdd0a3aec1e6ccbb3b"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.31.0/switchboard-0.31.0-macos-x64.tar.gz"
    sha256 "ccb7a977b6cb59049cc7baaad95a589c5529bba17defc7b5a6b1e087e56e3b87"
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
