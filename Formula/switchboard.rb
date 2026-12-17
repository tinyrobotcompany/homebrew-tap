# Written by Switchboard's release workflow for v0.66.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.66.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.66.0/switchboard-0.66.0-macos-arm64.tar.gz"
      sha256 "4801b70d960ac4dce5db33d5e355b3f246dd8b56e2632989775ed470187b09ce"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.66.0/switchboard-0.66.0-macos-x64.tar.gz"
      sha256 "5f1f39f9f0af050d0db5bcdc2f2acf04b50b3c9336229a184d7ed9cb3337f505"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.66.0/switchboard-0.66.0-linux-arm64.tar.gz"
      sha256 "14cff7cb9db84c3ab09998a8a959b529257c35d64126c90770c4f546bfc27ca0"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.66.0/switchboard-0.66.0-linux-x64.tar.gz"
      sha256 "83e739f2e637bc1ea092030eb6230968c482f2862e8e20f61cf98f568af533e7"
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
