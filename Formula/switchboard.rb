# Written by Switchboard's release workflow for v0.59.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.59.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.59.1/switchboard-0.59.1-macos-arm64.tar.gz"
      sha256 "fc5215eb65dfa87269489320bf1f37877d62e9e9dc04cb91b899a7da243ba4d9"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.59.1/switchboard-0.59.1-macos-x64.tar.gz"
      sha256 "7970fe6faadc4623636c3000bbc6ab2451c7378432304ed9d911351984e7d22d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.59.1/switchboard-0.59.1-linux-arm64.tar.gz"
      sha256 "6848c46c08b7ac437868dcc2cbc99977c73277d897ec04d40d9f3195ce37edf8"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.59.1/switchboard-0.59.1-linux-x64.tar.gz"
      sha256 "c72450abe21ce092041631a790f6c86a46c0ed6c11f13f51213e7e3c83e46e71"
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
