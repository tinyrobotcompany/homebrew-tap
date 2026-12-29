# Written by Switchboard's release workflow for v0.78.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.78.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.0/switchboard-0.78.0-macos-arm64.tar.gz"
      sha256 "ef1db6033db7e03d89bb3a5c6086a454980a0d33f1e41ea37836c36d5fff9fd5"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.0/switchboard-0.78.0-macos-x64.tar.gz"
      sha256 "fc66c9737749a8113510958020c2acc17c4a4bd4f7468c898405ac8364cdcaed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.0/switchboard-0.78.0-linux-arm64.tar.gz"
      sha256 "f63362523b4ab2d71e5d1d63560b731e454888e65374098f4943882816d61b49"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.78.0/switchboard-0.78.0-linux-x64.tar.gz"
      sha256 "d083b61501c07b645519b3f13accfb64fc4248eb16692662636c64ee624d29f7"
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
