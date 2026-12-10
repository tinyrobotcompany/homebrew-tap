# Written by Switchboard's release workflow for v0.29.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.29.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.0/switchboard-0.29.0-macos-arm64.tar.gz"
    sha256 "0951c82bb4da1334f97c74b088820ad6ea1346675ad1fc44ba40d5c843e520ac"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.0/switchboard-0.29.0-macos-x64.tar.gz"
    sha256 "343c2492c57ea9b5df32b10557da64df7a2d24d14d09dd6bba7a9bba3fc0088a"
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
