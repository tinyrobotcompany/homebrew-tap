# Written by Switchboard's release workflow for v0.52.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.52.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.0/switchboard-0.52.0-macos-arm64.tar.gz"
      sha256 "889a643da2cdf1e693593e2520415044883b080c09ee8bb180b01fccad9eee35"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.0/switchboard-0.52.0-macos-x64.tar.gz"
      sha256 "0a3e02afe95a8906b8677e24dbd62b7da131ca5d66a7f4ad1ba1772193efc7dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.0/switchboard-0.52.0-linux-arm64.tar.gz"
      sha256 "04356582e7fb83f1b9c426739f0b72d10873e3289819f60c486f6881114e9881"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.0/switchboard-0.52.0-linux-x64.tar.gz"
      sha256 "620352705dbeb5c8796453296ab78234cd4bb2cf6fe1c166dcb13764ef2e18d4"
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
