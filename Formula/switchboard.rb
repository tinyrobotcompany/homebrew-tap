# Written by Switchboard's release workflow for v0.73.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.73.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.73.0/switchboard-0.73.0-macos-arm64.tar.gz"
      sha256 "205de58fbf3ad8ea709208f4e6c4db410104b3097ce6a9e2ddc6c1717bdfe182"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.73.0/switchboard-0.73.0-macos-x64.tar.gz"
      sha256 "a66f469f627f8a8dce09b96630b50ebb8ef1d90783c162f42e8b8a2238261106"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.73.0/switchboard-0.73.0-linux-arm64.tar.gz"
      sha256 "92a58f044bddeb45fbcc7e93a63cdacb4e655b19d611a62f6e41cb4d3db16465"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.73.0/switchboard-0.73.0-linux-x64.tar.gz"
      sha256 "834811088a084da30ba8c497266c66b33aa6d39b0b941b53414d48fdd1083af2"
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
