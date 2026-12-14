# Written by Switchboard's release workflow for v0.49.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.49.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.0/switchboard-0.49.0-macos-arm64.tar.gz"
      sha256 "9dad5c2d69787eee12e7c5c30502695c560237cae9b401b8308d953049d7668d"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.0/switchboard-0.49.0-macos-x64.tar.gz"
      sha256 "c165e6fc700254da2b3076e1abefacd70621563ec49d11f059608625de80a1ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.0/switchboard-0.49.0-linux-arm64.tar.gz"
      sha256 "540690147e3fcbdac5e555580336b0ba17141151c73a15d83e37d9245939ebc3"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.0/switchboard-0.49.0-linux-x64.tar.gz"
      sha256 "f31ced4a7b47747f8f6c31b101c8d6dd423735e6eedf261dc80f82666d65c159"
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
