# Written by Switchboard's release workflow for v0.53.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.53.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.0/switchboard-0.53.0-macos-arm64.tar.gz"
      sha256 "575d769a6155a07c4fb5ce958a3b4f59cfca93a01be1c38a520ab526ed66a5d2"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.0/switchboard-0.53.0-macos-x64.tar.gz"
      sha256 "83676539dc42f241cd131867c6fe513bb9b8b95891235dec5cdd14047cb52f56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.0/switchboard-0.53.0-linux-arm64.tar.gz"
      sha256 "cca8f5295dced6abbde26d9f4cf33de4882d3bfd57aeb64995a483cadf42b710"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.53.0/switchboard-0.53.0-linux-x64.tar.gz"
      sha256 "d77f183338bd0eba3daf469547f6c887b70092c9d08cd87c92fc696ca8a550d7"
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
