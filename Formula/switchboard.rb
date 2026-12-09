# Written by Switchboard's release workflow for v0.25.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.25.1"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.25.1/switchboard-0.25.1-macos-arm64.tar.gz"
    sha256 "b33b95c68919d95d3a8b08153c6a6832ccd90f2be18298215e6a304aeb597745"
  end

  on_intel do
    url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.25.1/switchboard-0.25.1-macos-x64.tar.gz"
    sha256 "1a8be90fd324841b7b1554bb43eba9320a8f0a23acc161e40dd8354efb035f3d"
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
