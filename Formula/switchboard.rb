# Written by Switchboard's release workflow for v0.26.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.26.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.26.0/switchboard-0.26.0-macos-arm64.tar.gz"
    sha256 "86f54f7b73efbb873f27ab8795e1d280e2b743acca9070fa53c1ee360ae1dee9"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.26.0/switchboard-0.26.0-macos-x64.tar.gz"
    sha256 "c950e091a6db34bef4840650f793740ed1d77b3e8cca54951f6522513299a93f"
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
