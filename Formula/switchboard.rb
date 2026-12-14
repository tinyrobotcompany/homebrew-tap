# Written by Switchboard's release workflow for v0.48.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.48.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.1/switchboard-0.48.1-macos-arm64.tar.gz"
      sha256 "fee4e93e9ed98f9670c76d4886561e45156afd3367877db7bec863dd0b3ffa1a"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.1/switchboard-0.48.1-macos-x64.tar.gz"
      sha256 "bc8b8dbe4d6a37d6b2cb7722213ec844e5f06af55f49dd6cb7f60c9a809b51a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.1/switchboard-0.48.1-linux-arm64.tar.gz"
      sha256 "76538b0e850193638fca4f9f13ce5580579dec46880f8036913efe4ec0a3a4ee"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.48.1/switchboard-0.48.1-linux-x64.tar.gz"
      sha256 "54a75937e5d4b8d6c600d9a5e9eb19e23d04f616e495c92c84aa2f9041c30848"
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
