# Written by Switchboard's release workflow for v0.42.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.42.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.42.0/switchboard-0.42.0-macos-arm64.tar.gz"
      sha256 "807afb8c2f39fb9a3862f46bb87ae4c62976537d0a279780ebae36a3d98431aa"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.42.0/switchboard-0.42.0-macos-x64.tar.gz"
      sha256 "da0af6d6453aa90b5ce4ca326d4f315243bdca65c990f328804646e9e35bca68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.42.0/switchboard-0.42.0-linux-arm64.tar.gz"
      sha256 "7982587a5c74dacf965f9375f58f63742db9f6e7a4b3e29bfac5cdf074432a44"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.42.0/switchboard-0.42.0-linux-x64.tar.gz"
      sha256 "caaeaa79458afb00eb2d16aba507f2f9ebf9e9413aa3f5503c30c550293c7440"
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
