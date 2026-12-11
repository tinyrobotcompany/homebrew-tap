# Written by Switchboard's release workflow for v0.36.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.36.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.36.0/switchboard-0.36.0-macos-arm64.tar.gz"
      sha256 "ae9061e0b8e8e161b1c63853b69eb7a5f68e6dca6d1b6da8a137fe32f8fc9596"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.36.0/switchboard-0.36.0-macos-x64.tar.gz"
      sha256 "b23b07db576e16b84ea345adefd173f3bdf4f77d04cceddee2032328399ff468"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.36.0/switchboard-0.36.0-linux-arm64.tar.gz"
      sha256 "76951d277ae5cb5e9738368eae05e869247b737f864f02f06b9c95c7e568b47b"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.36.0/switchboard-0.36.0-linux-x64.tar.gz"
      sha256 "a5ebc302591a272a5b8d9fe2510d18516b79a1a7daebffab0a1517cb47c39721"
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
