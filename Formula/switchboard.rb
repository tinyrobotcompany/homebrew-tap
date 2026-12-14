# Written by Switchboard's release workflow for v0.47.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.47.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.47.0/switchboard-0.47.0-macos-arm64.tar.gz"
      sha256 "96891e32190361a5bc9f30534198669492f37341d428e5a04757c3b120ebf45a"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.47.0/switchboard-0.47.0-macos-x64.tar.gz"
      sha256 "ea3e20947ff7d89b760db6c37116c7bade378f412223f05efe80dc6a6d10ba4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.47.0/switchboard-0.47.0-linux-arm64.tar.gz"
      sha256 "918b04793974cd8ef165a96b82a25ab76c4903936716fe2da818c9c8ecbaabf7"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.47.0/switchboard-0.47.0-linux-x64.tar.gz"
      sha256 "283d83cdb4c38a2b501e475c96c91f8ee5e358bc5e9e1ef5baf2b74fadf02e88"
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
