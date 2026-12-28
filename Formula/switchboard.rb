# Written by Switchboard's release workflow for v0.77.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.77.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.77.1/switchboard-0.77.1-macos-arm64.tar.gz"
      sha256 "c379757b573d6f316a53622024fa2fc76cef6be0c47af69664792f8d7f9a87b0"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.77.1/switchboard-0.77.1-macos-x64.tar.gz"
      sha256 "5e743049d55b8d527eebe901e720490a2430f68481df084fc97c5004c22eb8ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.77.1/switchboard-0.77.1-linux-arm64.tar.gz"
      sha256 "72bbf2f7fc0124089539ef64ded68fc349bf5e7bbee286be213bec1932124681"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.77.1/switchboard-0.77.1-linux-x64.tar.gz"
      sha256 "393da95bfc102506a1603ae4d2bc0e0e4acfd6194dd964c114436c98b2f70930"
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
