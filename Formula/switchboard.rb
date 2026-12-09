# Written by Switchboard's release workflow for v0.25.2; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.25.2"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.25.2/switchboard-0.25.2-macos-arm64.tar.gz"
    sha256 "c90efc1c5782ef51aa8e9a1b5fa7e93e21d271dafd7bf50e269000f7bb93bc5a"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.25.2/switchboard-0.25.2-macos-x64.tar.gz"
    sha256 "8b793b4476863de8b8552e93276011ec85afffdd5cae7364209c484a50276174"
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
