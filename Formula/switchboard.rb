# Written by Switchboard's release workflow for v0.24.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.24.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.24.0/switchboard-0.24.0-macos-arm64.tar.gz"
    sha256 "5ef614379f14e82c149a95104f707e913e55d3ae63691547ebb1d967bd66d87b"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.24.0/switchboard-0.24.0-macos-x64.tar.gz"
    sha256 "d2c9d18696e1c9c1e13338aa97f8bd5bf791a3920287d3e830252f708f125d48"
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
