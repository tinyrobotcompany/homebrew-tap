# Written by Switchboard's release workflow for v0.56.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.56.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.56.0/switchboard-0.56.0-macos-arm64.tar.gz"
      sha256 "b1cc0ddb89597d7be4be0dd1b7cc8a905b468de4cbbd1aa25956bc6ea10f31bf"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.56.0/switchboard-0.56.0-macos-x64.tar.gz"
      sha256 "9a7e1b44b976dfe49bed69626ae3a71fc59f0355e9fc91490c0ac0f1211615da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.56.0/switchboard-0.56.0-linux-arm64.tar.gz"
      sha256 "89d1ce813407c3093d70d83de71b37fb9b78147a38a73e32bf23c87d043c06b2"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.56.0/switchboard-0.56.0-linux-x64.tar.gz"
      sha256 "8b15fc050611183298af5f9520aad8abbf9b99e125aa02c3674fb3e7dc4c38ac"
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
