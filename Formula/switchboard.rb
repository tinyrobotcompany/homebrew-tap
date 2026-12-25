# Written by Switchboard's release workflow for v0.76.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.76.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.76.0/switchboard-0.76.0-macos-arm64.tar.gz"
      sha256 "3282fc867d777b79f9a5d6225e8569015cabd8e3f276091c418a63caec2a1b5b"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.76.0/switchboard-0.76.0-macos-x64.tar.gz"
      sha256 "2e21219eca6af6e21ef9326960addf24a4684343a3a5057310e28d847270ed7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.76.0/switchboard-0.76.0-linux-arm64.tar.gz"
      sha256 "7945351f3a921fd0a9f51cd309101a018388904e2bdf688e9b6b2b8e30e6c4d6"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.76.0/switchboard-0.76.0-linux-x64.tar.gz"
      sha256 "3a5e0a8d2f7d7fd3f244150bc47995cd51fef2aa618bf695e77464d3e9dd79d2"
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
