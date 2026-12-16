# Written by Switchboard's release workflow for v0.55.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.55.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.55.0/switchboard-0.55.0-macos-arm64.tar.gz"
      sha256 "24df8f06d6b307f7d68132be025017682a1eb664fe4b6ad1dcc2de5b02a5bbc8"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.55.0/switchboard-0.55.0-macos-x64.tar.gz"
      sha256 "7d06c23de2c8c6d240bdfb90319a88bb8268c3c32ac7e4e9af5316f6e25140e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.55.0/switchboard-0.55.0-linux-arm64.tar.gz"
      sha256 "657efdfa2e46a210538bb6ff26fb33801583b6412c148df4547ab5d6a83e0016"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.55.0/switchboard-0.55.0-linux-x64.tar.gz"
      sha256 "76a803da6ade05967f5d471344415db63205ec68c93cd2ff54a94394f7d2045b"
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
