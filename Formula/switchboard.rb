# Written by Switchboard's release workflow for v0.24.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.24.1"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.24.1/switchboard-0.24.1-macos-arm64.tar.gz"
    sha256 "58f41a00d2f786dff488fbe8bd7036782a1c374098cb6d039f223df49742dc8b"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.24.1/switchboard-0.24.1-macos-x64.tar.gz"
    sha256 "76c18386f941d1fd503ee06c9b7d9a202c36b6372ba54293edddd0717176bc10"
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
