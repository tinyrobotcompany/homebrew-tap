# Written by Switchboard's release workflow for v0.50.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.50.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.1/switchboard-0.50.1-macos-arm64.tar.gz"
      sha256 "112c138520d472ae84c524346e29fc8504a32096b29f83a24340f0b45196b7a3"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.1/switchboard-0.50.1-macos-x64.tar.gz"
      sha256 "6af162d57d5292bb888338534dc63ff661b68e2f67ddb049ca9d720a31b1745d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.1/switchboard-0.50.1-linux-arm64.tar.gz"
      sha256 "8e1419de606be699ae166f9244f4da1d158cf094b3fbeeea564f637f56958e71"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.1/switchboard-0.50.1-linux-x64.tar.gz"
      sha256 "ee2fb37cd6e5a57547439141364100b19c461d032610cff10c352de8a51ec5f8"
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
