# Written by Switchboard's release workflow for v0.80.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.80.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.80.0/switchboard-0.80.0-macos-arm64.tar.gz"
      sha256 "38744951b1d5673b3635bbc7db569e8ef6014fad0ecb4822a64ef7fb20fbfbbf"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.80.0/switchboard-0.80.0-macos-x64.tar.gz"
      sha256 "1a5f3034c8e9454d3695d2df4f23a3264ee037ef4cb184920b4830890e461bab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.80.0/switchboard-0.80.0-linux-arm64.tar.gz"
      sha256 "c7c9d5600adda699b4c7510398685824a3ef692ccbf4a837e6de8d5199ca5f40"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.80.0/switchboard-0.80.0-linux-x64.tar.gz"
      sha256 "697f5cbf7a5e96ace1860871514691af25161f92e1d97b30392d2fd1628642d3"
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
