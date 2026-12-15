# Written by Switchboard's release workflow for v0.52.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.52.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.1/switchboard-0.52.1-macos-arm64.tar.gz"
      sha256 "6ea22a90fba15573b798d6f4707843a416367cd62cf6e0458e6492508a138afd"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.1/switchboard-0.52.1-macos-x64.tar.gz"
      sha256 "16f163197d716d7574cf3c9790bac845a61dd37f1491f12807dc7e9ae80e99f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.1/switchboard-0.52.1-linux-arm64.tar.gz"
      sha256 "8d9fa04cbc7a7cd7f5e7c87f85f0cafe9363ac7a09f11bde4dd8b89aae027529"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.52.1/switchboard-0.52.1-linux-x64.tar.gz"
      sha256 "5c98992a444208f263ed27e8c14c43b0ec313aa52a607c10ea1ae5042cac6479"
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
