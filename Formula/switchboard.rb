# Written by Switchboard's release workflow for v0.67.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.67.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.67.0/switchboard-0.67.0-macos-arm64.tar.gz"
      sha256 "0688d2c01c01c5e54b55b00b202377fd932aeb062004c26cdb220cc9d6127df0"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.67.0/switchboard-0.67.0-macos-x64.tar.gz"
      sha256 "b8387ef89bdc303a56e300a8b1e2ed1b94090f7dea0e029472bda0639a8631c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.67.0/switchboard-0.67.0-linux-arm64.tar.gz"
      sha256 "65ce2f7b1f126539730c0dd816979b95c9ed20f9e7dbb2bd4f11e1bf2f394a4c"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.67.0/switchboard-0.67.0-linux-x64.tar.gz"
      sha256 "3cc2a3549af0904130b5fa8384a91a91465ee9a7eb224f0c0ed26500f516cb04"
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
