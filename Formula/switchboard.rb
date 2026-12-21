# Written by Switchboard's release workflow for v0.69.4; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.69.4"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.4/switchboard-0.69.4-macos-arm64.tar.gz"
      sha256 "8a7470a1ddc5870f6bbff5635e64d14a94360808fa197df788c0e63728a9f4f7"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.4/switchboard-0.69.4-macos-x64.tar.gz"
      sha256 "2dd315a1836d0121f42f5ac28fa5dd6b341b30e601712ab78e79fe7a8d6f03a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.4/switchboard-0.69.4-linux-arm64.tar.gz"
      sha256 "835f44220b3a63dc8eab1003364982a2ba293211a9e43ee81798c9c7fda237b8"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.4/switchboard-0.69.4-linux-x64.tar.gz"
      sha256 "bde6ea6e3110e8b37a18481b9d3e009804b97ae32a9c0f8967f611d9ef1b00bf"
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
