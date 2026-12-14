# Written by Switchboard's release workflow for v0.48.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.48.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.0/switchboard-0.48.0-macos-arm64.tar.gz"
      sha256 "1482c3bcf428f7725b5ee770b1b5eeeab0d8a68df364f2110206fa4fb5a48317"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.0/switchboard-0.48.0-macos-x64.tar.gz"
      sha256 "84904377af9e964f24861ad85e3fcb0eb7c73365dfc72161f05a8e87a808fee7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.0/switchboard-0.48.0-linux-arm64.tar.gz"
      sha256 "85b0f92b349613d7d4052ec992707c1745444b5c65983606f6de2922c82040cb"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.0/switchboard-0.48.0-linux-x64.tar.gz"
      sha256 "9e779a79b6b94540a37e8a1a51e79891be828d81ad821a8101c8bc00f3ea9d2b"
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
