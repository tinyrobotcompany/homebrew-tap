# Written by Switchboard's release workflow for v0.29.5; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.29.5"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.5/switchboard-0.29.5-macos-arm64.tar.gz"
    sha256 "98c5660ccdd979b66e0b8aa3823db899649a6df0788848ac85112f9f9860dfde"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.29.5/switchboard-0.29.5-macos-x64.tar.gz"
    sha256 "d4c73416422eb173b89849a8163a7d91c1524f9aabbadf6374b79f1c8cc5ccd1"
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
