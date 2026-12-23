# Written by Switchboard's release workflow for v0.72.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.72.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.72.0/switchboard-0.72.0-macos-arm64.tar.gz"
      sha256 "1cd64c28dcd8533c3c218d2c3ee0ce256701401de062e64f3039a935ecb5fa16"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.72.0/switchboard-0.72.0-macos-x64.tar.gz"
      sha256 "2d4886ea2ef7ed0a2c9042e0edb6ff9206f4a0f2861549553db7190d79984b4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.72.0/switchboard-0.72.0-linux-arm64.tar.gz"
      sha256 "16375f22499beb0e4cc62c47c80b4c172fe50f73511bde4a2f77650048fa51a9"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.72.0/switchboard-0.72.0-linux-x64.tar.gz"
      sha256 "18fd6ff49cb05e79de317412e3df21b154c7a7e1470342e56b3b55d03edf154c"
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
