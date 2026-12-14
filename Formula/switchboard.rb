# Written by Switchboard's release workflow for v0.46.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.46.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.46.0/switchboard-0.46.0-macos-arm64.tar.gz"
      sha256 "8cb820d9956d613f5809b895e6080cb1737ee7d20e4831e21e5ecf5d40cf23c1"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.46.0/switchboard-0.46.0-macos-x64.tar.gz"
      sha256 "6dd56db02df0247477b6929d88a8effd11cb667a48b33bb3c6849bfba932aba0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.46.0/switchboard-0.46.0-linux-arm64.tar.gz"
      sha256 "77607e3f1c7641a6e591b591b5fb84aa15b2c73e46750dc4f902a8bccb2f814c"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.46.0/switchboard-0.46.0-linux-x64.tar.gz"
      sha256 "67ca823792bcf311607f21fce336a575d629f169bd7f37b11965e65088067c14"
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
