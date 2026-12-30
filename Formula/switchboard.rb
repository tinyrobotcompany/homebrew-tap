# Written by Switchboard's release workflow for v0.79.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.79.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.79.0/switchboard-0.79.0-macos-arm64.tar.gz"
      sha256 "9f8a7b58ee08f0d758bd5d9327696beab35118d5368b01f7888db4a46d1c8aab"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.79.0/switchboard-0.79.0-macos-x64.tar.gz"
      sha256 "2e67e6073b4cc55a9cc6578991946767331051e13f8c2a71b5a304e62e283b73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.79.0/switchboard-0.79.0-linux-arm64.tar.gz"
      sha256 "fb17c0ff9c520af0289512925e410c2420acf11780dcf5b16bfadb68207cedc8"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.79.0/switchboard-0.79.0-linux-x64.tar.gz"
      sha256 "b295801ea482558f25ac5096b6b9b6b70711a78ec57c3825378bbea074f17a7b"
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
