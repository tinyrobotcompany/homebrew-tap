# Written by Switchboard's release workflow for v0.32.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.32.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.32.0/switchboard-0.32.0-macos-arm64.tar.gz"
    sha256 "76d6c7654ebafe221c09a98e49897ef51c0b3f8c5980d0dbea4f11ddc4ca585d"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.32.0/switchboard-0.32.0-macos-x64.tar.gz"
    sha256 "e3bc57796c2244ddbb7b6024556f3c0b5d983976b7ef81a387f4725943d47938"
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
