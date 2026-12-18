# Written by Switchboard's release workflow for v0.68.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.68.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.0/switchboard-0.68.0-macos-arm64.tar.gz"
      sha256 "5d053e45fe927b8a290e3da8c392fe57202ad022888878180f90682745714327"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.0/switchboard-0.68.0-macos-x64.tar.gz"
      sha256 "a83c08c3b80ffbdaee7a9fbacf08e548989bf2b5cf7a6514a3be3933b5be2c96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.0/switchboard-0.68.0-linux-arm64.tar.gz"
      sha256 "af53344a845b7919818cd6bcd156a042509aac847af1f733d8cef8e3dcec5ed0"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.0/switchboard-0.68.0-linux-x64.tar.gz"
      sha256 "a8b52e2a1691b74d889f55d08da024ee662b17cf53cd3a35aa8369ed9f56e2ec"
    end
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
