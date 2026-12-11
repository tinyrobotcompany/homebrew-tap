# Written by Switchboard's release workflow for v0.33.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.33.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.33.0/switchboard-0.33.0-macos-arm64.tar.gz"
    sha256 "31a32a23bb1a35747953a4f71273be399bcc1d517cfb2555395511cb227cdfa0"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.33.0/switchboard-0.33.0-macos-x64.tar.gz"
    sha256 "15b47a7d118829213b96d9db3c2d9e4c6870194c009485324d3357975adf16ac"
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
