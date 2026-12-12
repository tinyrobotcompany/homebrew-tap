# Written by Switchboard's release workflow for v0.41.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.41.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.1/switchboard-0.41.1-macos-arm64.tar.gz"
      sha256 "ede912bf2ba45e66d8a160f29801d7eb26349f6ca824a85b64c29df232416cbb"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.1/switchboard-0.41.1-macos-x64.tar.gz"
      sha256 "421d26e74af3aecf022b533e1de53919b887c2bc6be5fb3d58b83dc68731d629"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.1/switchboard-0.41.1-linux-arm64.tar.gz"
      sha256 "160805b4afb4ce7f3e42f0a7a3a6bfc083f6040d6a7ea811115ff463357295c5"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.41.1/switchboard-0.41.1-linux-x64.tar.gz"
      sha256 "28d4bec56f276d9303c9d3da90f847cda5cb8c34530480e71a4e17bceebf4471"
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
