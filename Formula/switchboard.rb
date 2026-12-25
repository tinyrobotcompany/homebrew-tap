# Written by Switchboard's release workflow for v0.75.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.75.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.75.0/switchboard-0.75.0-macos-arm64.tar.gz"
      sha256 "819c968be2f72a935f4ceb4844777dd359f32aed24ee98dab777a67b47f16de9"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.75.0/switchboard-0.75.0-macos-x64.tar.gz"
      sha256 "5b6f6825440c12c7f6f2e3d02abbfeb20abda165cfcb59afe03178bfbaafb66f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.75.0/switchboard-0.75.0-linux-arm64.tar.gz"
      sha256 "3a9d2004d8b6d79d20d9cb80ab9558f26123408e35194e99051a0cded15cf408"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.75.0/switchboard-0.75.0-linux-x64.tar.gz"
      sha256 "f166e0a882a4c1d539b7e4916331e080e6329097024455be2d9e0d94adfc6b97"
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
