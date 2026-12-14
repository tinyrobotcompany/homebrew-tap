# Written by Switchboard's release workflow for v0.50.2; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.50.2"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.2/switchboard-0.50.2-macos-arm64.tar.gz"
      sha256 "73497375e5d48bb0b29012c89412d2e874c27bfde9e17b572063b01082d3e2a4"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.2/switchboard-0.50.2-macos-x64.tar.gz"
      sha256 "91c37e1bf0e903a52a0a09650be2eb0efddaf53db6f5b2417bafc0bf08ac57e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.2/switchboard-0.50.2-linux-arm64.tar.gz"
      sha256 "2f924e42df1c88a79aa1f08b5231b35b25253aaa2a66be637f930983b77a730a"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.2/switchboard-0.50.2-linux-x64.tar.gz"
      sha256 "418edd94e2a66ab15405a1770281bb4d7f42ce6fa8f57c2e28b180345dbe14b1"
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
