# Written by Switchboard's release workflow for v0.61.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.61.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.61.0/switchboard-0.61.0-macos-arm64.tar.gz"
      sha256 "5c908f521df43608cff0456f0240a767b8804b7945ea1168f01962e3b06f059f"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.61.0/switchboard-0.61.0-macos-x64.tar.gz"
      sha256 "058aab384791b68d02a2922c4ca400a5d85398296372676a195c12eaf252a9b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.61.0/switchboard-0.61.0-linux-arm64.tar.gz"
      sha256 "07ab98681bad8c3998953d33885e117d2bbbe8ab5f89c05e6e123b423fc9fe5c"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.61.0/switchboard-0.61.0-linux-x64.tar.gz"
      sha256 "eb80581a3aef84a5fa0cf06da7263ced94968d06761d2efa56e0e263fdce70ed"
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
