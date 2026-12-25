# Written by Switchboard's release workflow for v0.74.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.74.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.74.0/switchboard-0.74.0-macos-arm64.tar.gz"
      sha256 "28df175849517dbaf038b5a9dfe7022edf2a01f857036c5f542703ecbee71acd"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.74.0/switchboard-0.74.0-macos-x64.tar.gz"
      sha256 "acd221323d143c0f693e7ac6c402d31f369b06e3c3eb7e406ff7de9080b53e64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.74.0/switchboard-0.74.0-linux-arm64.tar.gz"
      sha256 "6881eb6401dac5d0846ac6e8d4167ee198a2d50e1fa2f387bb81ef8598aac85a"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.74.0/switchboard-0.74.0-linux-x64.tar.gz"
      sha256 "431eb19ca615cbe04efce34a25fa611f5f7164caec4b67a34b462a8690febef9"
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
