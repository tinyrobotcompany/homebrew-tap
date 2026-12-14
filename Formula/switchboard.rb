# Written by Switchboard's release workflow for v0.50.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.50.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.0/switchboard-0.50.0-macos-arm64.tar.gz"
      sha256 "b1f4ef215b631f879195ee50348a97707211141569ad0a8f1571917fada84f06"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.0/switchboard-0.50.0-macos-x64.tar.gz"
      sha256 "90e774da3e4c800f688f9e73fd842eb9a0f25955db920d5645b00fcdaed3fbcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.0/switchboard-0.50.0-linux-arm64.tar.gz"
      sha256 "ea3bab56677de9e9934d1fe311a334471b9de6140e24256343032c3f3885c8e2"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.50.0/switchboard-0.50.0-linux-x64.tar.gz"
      sha256 "80801127707a97bbccdb01959cb437e3909ff089db6511629d73ee8e37d60d6c"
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
