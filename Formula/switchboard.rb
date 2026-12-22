# Written by Switchboard's release workflow for v0.70.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.70.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.0/switchboard-0.70.0-macos-arm64.tar.gz"
      sha256 "ccc5cc1e6e324ed74a4d0f72bc73015c50b0af07fa1d7267a9ee97a70a7197b3"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.0/switchboard-0.70.0-macos-x64.tar.gz"
      sha256 "3b8ad4e7f1b5a37cf7849fffb9c2425199bfb055929288f977ead2803faa0172"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.0/switchboard-0.70.0-linux-arm64.tar.gz"
      sha256 "1f435541d61aca1fc0b06ba26f00390844706ef029b78ba949e8b5851c002a01"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.0/switchboard-0.70.0-linux-x64.tar.gz"
      sha256 "f61751daf7700c7e5d1c4df74930c44e3ea7d3947288212fd2f74cdf9ceea362"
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
