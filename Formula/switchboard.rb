# Written by Switchboard's release workflow for v0.69.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.69.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.0/switchboard-0.69.0-macos-arm64.tar.gz"
      sha256 "f6dd9340ad3c43729a2f269128f864660cab2e0afc2176872d1d0af40f27fa96"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.0/switchboard-0.69.0-macos-x64.tar.gz"
      sha256 "d7f950dbe45d8614ec9de66d3a65b8580f4bb9fcd01d578b480b53c8267c6029"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.0/switchboard-0.69.0-linux-arm64.tar.gz"
      sha256 "dd7df142050904a2f133a317749aaaced4a5fc37f7775138e4a83608dc91b56c"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.69.0/switchboard-0.69.0-linux-x64.tar.gz"
      sha256 "1e00c52b7702fcfa5328595a83600eed2cda7d75b3cb549987e0618dccf600b8"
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
