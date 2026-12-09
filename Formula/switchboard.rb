# Written by Switchboard's release workflow for v0.24.2; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.24.2"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.24.2/switchboard-0.24.2-macos-arm64.tar.gz"
    sha256 "f8ca6368b0352b2a19462132c6e6fdd71ee8850b0e7087269db4759aa3951b06"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.24.2/switchboard-0.24.2-macos-x64.tar.gz"
    sha256 "db53e744ccbf886fb4a60ddc75c7d6c7f67aa549685ff65226e71c7693d4e197"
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
