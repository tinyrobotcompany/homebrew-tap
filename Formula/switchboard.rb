# Written by Switchboard's release workflow for v0.62.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.62.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.0/switchboard-0.62.0-macos-arm64.tar.gz"
      sha256 "c3eef0d5872fbd4ae8e2a1285880736d04f17fefa019e136c0c225290e8d1ec1"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.0/switchboard-0.62.0-macos-x64.tar.gz"
      sha256 "8f19e96eb3cd39bab45254e0de062ce61747b5908ddb9ffb1cfa83dad538ddda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.0/switchboard-0.62.0-linux-arm64.tar.gz"
      sha256 "782e03edd410b5e0b691e60e932ca5f93a8cb6beee6d5ab2989bd4610ce1b1dc"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.62.0/switchboard-0.62.0-linux-x64.tar.gz"
      sha256 "0f189b7895592f5e66c0e255349bb27c54fd83e394a1f0832ae0620bb79bf0fa"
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
