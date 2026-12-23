# Written by Switchboard's release workflow for v0.70.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.70.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.1/switchboard-0.70.1-macos-arm64.tar.gz"
      sha256 "4aada0fed83bc07b52289a90ea593b78b4442738ce0310f307cb8b43d5fa5cf9"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.1/switchboard-0.70.1-macos-x64.tar.gz"
      sha256 "1a677ac82be1de7cf22a945ccb8ec978fe92200d65c89c8a3f3fc756437942de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.1/switchboard-0.70.1-linux-arm64.tar.gz"
      sha256 "4e07bf1ebc18466d0264a8ee0d2f3dfa44cbc839a88c52975f968d35ffc5dadc"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.70.1/switchboard-0.70.1-linux-x64.tar.gz"
      sha256 "7adb1a14f190536a52dd0bcf4cf4e022838dbc48b3b7b8391b126f07d0416946"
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
