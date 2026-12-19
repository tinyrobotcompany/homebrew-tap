# Written by Switchboard's release workflow for v0.68.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.68.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.1/switchboard-0.68.1-macos-arm64.tar.gz"
      sha256 "8e078e68dcd27008198e43e0f9d40fb4eec32f607d9c57a8b67f9d58f3145359"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.1/switchboard-0.68.1-macos-x64.tar.gz"
      sha256 "a5915a0215da396d6e7fc4cb920e6125d8ee0946f6fcb38e9a3abfc6fd1d39d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.1/switchboard-0.68.1-linux-arm64.tar.gz"
      sha256 "19ae433c75f4a76230cd2b19618b9522cc30aa162092d65431e9914611f5f17f"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.1/switchboard-0.68.1-linux-x64.tar.gz"
      sha256 "33a9c5ebcfa5e7d1ad587c4fe9f4404b7576757ad01f194441140e12bf92ed81"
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
