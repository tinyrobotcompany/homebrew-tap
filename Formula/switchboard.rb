# Written by Switchboard's release workflow for v0.41.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.41.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.0/switchboard-0.41.0-macos-arm64.tar.gz"
      sha256 "2cc10d60b1ec234438f7154269d92276b423c614d0fedc847dbc7c522c15a26a"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.0/switchboard-0.41.0-macos-x64.tar.gz"
      sha256 "fc002eb114da0f2a6c39e695ea1ef51fbcb7a85f38747f7a383cff9dac3b7bcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.0/switchboard-0.41.0-linux-arm64.tar.gz"
      sha256 "1d672ae94435a064077f7f35d803e1945b751995fcd152a2fce72d12606c151e"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.0/switchboard-0.41.0-linux-x64.tar.gz"
      sha256 "ade9cb73e11e8be67b6b4fd2ff936b78c6f40800961a7bb26a1ec6fd447435e8"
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
