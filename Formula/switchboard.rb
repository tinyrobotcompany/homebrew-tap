# Written by Switchboard's release workflow for v0.40.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.40.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.40.0/switchboard-0.40.0-macos-arm64.tar.gz"
      sha256 "e6e21c4e62561af94f4230ac17149e460d01b7887be19e063d7170bd12a49ac7"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.40.0/switchboard-0.40.0-macos-x64.tar.gz"
      sha256 "7f92c7c2f18d281724624e727350050e74ea84043c82fc9481984b6d70ca6e06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.40.0/switchboard-0.40.0-linux-arm64.tar.gz"
      sha256 "51c0ae543ef5f95cd239ea7f2c1631cb7a6a841a08ceda0cbcfa32a50413b02b"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.40.0/switchboard-0.40.0-linux-x64.tar.gz"
      sha256 "32b8bc58b910eaa68d766bd9ee12dd541954716a9c1ff206725b3768cf434f5a"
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
