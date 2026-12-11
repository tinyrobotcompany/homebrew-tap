# Written by Switchboard's release workflow for v0.34.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.34.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.34.0/switchboard-0.34.0-macos-arm64.tar.gz"
      sha256 "e07da09238bae8d1621d95c225bc9d8cb7228fc14bd3bc6902a58b36bd021626"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.34.0/switchboard-0.34.0-macos-x64.tar.gz"
      sha256 "0edd45452936ff1ad8fc25b74b3a7a174ca8ef781a41f4096c4fec4e261f0e70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.34.0/switchboard-0.34.0-linux-arm64.tar.gz"
      sha256 "df843fb4d5c2c5c73ac1be11231a557789abca1791083ffcce3f37d871422c1f"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.34.0/switchboard-0.34.0-linux-x64.tar.gz"
      sha256 "b373abacc48f56dd5a9bcc49b09b7425c9db49d548a1a882e324d50e3bdfaa77"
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
