# Written by Switchboard's release workflow for v0.38.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.38.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.38.0/switchboard-0.38.0-macos-arm64.tar.gz"
      sha256 "4cb0fc14944686a2d68ce43599e541248d16b8bfb15a710dc730495d935b874f"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.38.0/switchboard-0.38.0-macos-x64.tar.gz"
      sha256 "559db01029b56d153c139bfa881ed63df64d5a69987ea1288a56db8b0e5c64c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.38.0/switchboard-0.38.0-linux-arm64.tar.gz"
      sha256 "c1909602eaffcd6a1d0643a3af7339107e45a2d4fecb627619d9fa7c9bd3e6aa"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.38.0/switchboard-0.38.0-linux-x64.tar.gz"
      sha256 "65864cc44513561556a9a12f2edb34b7427576ac70e7e7ee5f55c4f413b05b65"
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
