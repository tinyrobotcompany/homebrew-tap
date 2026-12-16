# Written by Switchboard's release workflow for v0.60.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.60.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.60.0/switchboard-0.60.0-macos-arm64.tar.gz"
      sha256 "960f105aedb6098467235319f5b4f2c33d8727a52ee67d206cc91be608376bd6"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.60.0/switchboard-0.60.0-macos-x64.tar.gz"
      sha256 "ac5429951c99aac4aed2796ff68deef03003d95e5e6522adf135eecc19b2e653"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.60.0/switchboard-0.60.0-linux-arm64.tar.gz"
      sha256 "f398509386fe19928e20723514970ef6ee669af17bc8c820d5d7278efad56817"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.60.0/switchboard-0.60.0-linux-x64.tar.gz"
      sha256 "125978e8c353f2d35dc76804c1c7654c3459666d6eb43a364acae4ed2ee4e6b9"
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
