# Written by Switchboard's release workflow for v0.78.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.78.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.1/switchboard-0.78.1-macos-arm64.tar.gz"
      sha256 "e3a1ccc50bdb59f487f6270c08068fb5b63616d04ac0c3ae003f554e069efb67"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.1/switchboard-0.78.1-macos-x64.tar.gz"
      sha256 "560e21caab63a94502f8dd4731d558162634420687bcff340ca883af450e1f04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.1/switchboard-0.78.1-linux-arm64.tar.gz"
      sha256 "01f3a1a0ac08dd81c3312a680abcd9d9ade5519a242f029441158a886bdc586b"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.1/switchboard-0.78.1-linux-x64.tar.gz"
      sha256 "e1a65e4189d62bd281a618641eac69dfdf42d796586d8da7d9f9e0c4f92e63d1"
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
