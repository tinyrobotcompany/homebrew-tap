# Written by Switchboard's release workflow for v0.69.5; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.69.5"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.5/switchboard-0.69.5-macos-arm64.tar.gz"
      sha256 "0d51449ace790b9b3b1204d44c4ee9dbbacd02ea099c082bb4bcf1f6049b797e"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.5/switchboard-0.69.5-macos-x64.tar.gz"
      sha256 "19a71fe60c420ce24b36ec14a7c2d8a52f09ef88308d7fa13d99b167d4ebff49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.5/switchboard-0.69.5-linux-arm64.tar.gz"
      sha256 "42e61d7f1f86f407ad043aab17252fdb5d3c35ea00ecc02d6b747bacbd4f7d01"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.5/switchboard-0.69.5-linux-x64.tar.gz"
      sha256 "dd9c8fb8884fcd37d0bc7068c011f7cb2d9abcec50999b9ac662dfd22694efa7"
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
