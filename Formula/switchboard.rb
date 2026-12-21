# Written by Switchboard's release workflow for v0.69.2; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.69.2"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.2/switchboard-0.69.2-macos-arm64.tar.gz"
      sha256 "131d0f75ccc6fc97ac06b49eb033307420aace85c49228b7e55124598182458d"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.2/switchboard-0.69.2-macos-x64.tar.gz"
      sha256 "85c6bf0edc8c9fc58f6f48cba118420d7c7ca48884db1e3ba53240a0b6e62f2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.2/switchboard-0.69.2-linux-arm64.tar.gz"
      sha256 "97aea88d0acaacb4c6e93a092ef24f80d33f3bf5d1568931b3e01987eb877efc"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.2/switchboard-0.69.2-linux-x64.tar.gz"
      sha256 "9d6b1912c9c5eaf8de36a6314031a00e746819cd9ca5e3cc3fddaa268b9455ea"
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
