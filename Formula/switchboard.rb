# Written by Switchboard's release workflow for v0.53.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.53.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.1/switchboard-0.53.1-macos-arm64.tar.gz"
      sha256 "60ec7190c7af1460a20e42adcf0e2d4fda6c07e300a88dc5e1ae6a9f7064612a"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.1/switchboard-0.53.1-macos-x64.tar.gz"
      sha256 "62104292653e8bddc48672172b15b11e3154ed843b4a15f52699d0693f9b9ce5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.1/switchboard-0.53.1-linux-arm64.tar.gz"
      sha256 "bf2105df10b1fa3b24cd18583fa5748519590f69ca0880407d09097ab60fb4d9"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.1/switchboard-0.53.1-linux-x64.tar.gz"
      sha256 "3fd769518baae6c6c4f9dbce362b5d8d14d022910ba9da15c4d59a8caca663ab"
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
