# Written by Switchboard's release workflow for v0.35.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.35.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.35.0/switchboard-0.35.0-macos-arm64.tar.gz"
      sha256 "fcbf432e9d15b2ce92d4bf0f84953b5f489d7f27cede8d0845739275e4f7798d"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.35.0/switchboard-0.35.0-macos-x64.tar.gz"
      sha256 "9672c162ee0bc1a8c1cb06e6aa8839d26496ca78601ded020bbdb73a8dbd31b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.35.0/switchboard-0.35.0-linux-arm64.tar.gz"
      sha256 "556c5aa0624ae6d8b857f206f3beb45fd0d52cfa87207a4e9bcc8caab2507fa8"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.35.0/switchboard-0.35.0-linux-x64.tar.gz"
      sha256 "e86b314e8f1f4efc645b418a44b4e416e2e504c7b0e5087eb7e12cb3813d7d24"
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
