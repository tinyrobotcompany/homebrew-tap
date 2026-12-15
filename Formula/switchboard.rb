# Written by Switchboard's release workflow for v0.51.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.51.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.51.0/switchboard-0.51.0-macos-arm64.tar.gz"
      sha256 "3d69e2205612c021c8405661bc6e77d87d360963223f46972f520c17c3b7583d"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.51.0/switchboard-0.51.0-macos-x64.tar.gz"
      sha256 "91523d1385247a00ed4e7e5d8e933042831c4b24dae809b115d89c3b19082b09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.51.0/switchboard-0.51.0-linux-arm64.tar.gz"
      sha256 "87beae0ddb792584716345fb98e3fac9ae839e842d0400658aecc913e22a6c64"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.51.0/switchboard-0.51.0-linux-x64.tar.gz"
      sha256 "410575c1c489c971d7c547c02ac157531119b5afa6990c59e82264764f5027b1"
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
