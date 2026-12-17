# Written by Switchboard's release workflow for v0.64.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.64.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.0/switchboard-0.64.0-macos-arm64.tar.gz"
      sha256 "51aeb4b89d0f805c848381516ef43ce36a1b73c74804fd1bf60c6cb5d50a2193"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.0/switchboard-0.64.0-macos-x64.tar.gz"
      sha256 "8488222b65367719fb886a6e418b276c03094d9013838080abf2e5aa4a40f8ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.0/switchboard-0.64.0-linux-arm64.tar.gz"
      sha256 "bd1f1ec787c3caa948d4e1869ef4254c32e65ca16429f8d0d16f386e5d63e8bd"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.64.0/switchboard-0.64.0-linux-x64.tar.gz"
      sha256 "2829c651465a6c2fdbd8302052495f53170f7d830d418cbee9abe6d6ff800445"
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
