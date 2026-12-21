# Written by Switchboard's release workflow for v0.69.3; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.69.3"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.3/switchboard-0.69.3-macos-arm64.tar.gz"
      sha256 "58d79740daaf5743b0a7c941089ccf81caf35173a55221493dea126b315b07b5"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.3/switchboard-0.69.3-macos-x64.tar.gz"
      sha256 "06aed3d0b69bc64038bdc4ac0c28763c440031165bba980a1b715508b2948596"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.3/switchboard-0.69.3-linux-arm64.tar.gz"
      sha256 "5ceedbb80fd4566d2866d3bc3d12c53a4cc2bcc03cb02fbc304be5660c199b92"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.3/switchboard-0.69.3-linux-x64.tar.gz"
      sha256 "b83cb015930cf6358fd2d67ec02cacd317a96d0360ab9d18b73250cdca3075e2"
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
