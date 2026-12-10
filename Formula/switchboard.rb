# Written by Switchboard's release workflow for v0.29.3; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.29.3"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.3/switchboard-0.29.3-macos-arm64.tar.gz"
    sha256 "111026635f9ed03cfa1a883ca79898cf448b8020d316ac4b5ff1d5ebf4c9fbd0"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.3/switchboard-0.29.3-macos-x64.tar.gz"
    sha256 "acb908293deb98c2fa07cae35038cad7ce83f1bfb90c1619922cccf54e8804b0"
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
