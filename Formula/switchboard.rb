# Written by Switchboard's release workflow for v0.45.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.45.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.45.0/switchboard-0.45.0-macos-arm64.tar.gz"
      sha256 "d830342f6711057186e52673a949231f9fbf4cd0f54ae405547fc8a7b6d461d1"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.45.0/switchboard-0.45.0-macos-x64.tar.gz"
      sha256 "d98de0575aeca253d35878f4e3c90c58279559037759dffe9dbd8a1d4c39e392"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.45.0/switchboard-0.45.0-linux-arm64.tar.gz"
      sha256 "688a767c4bb60a30044a821c70abe735e0f6db134e959deca6c680f1132d88b4"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.45.0/switchboard-0.45.0-linux-x64.tar.gz"
      sha256 "b696593c1a4242c196b9d301a3d5ecb857e22b3828e3a7fd2ae2be77d18694a4"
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
