# Written by Switchboard's release workflow for v0.44.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.44.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.44.0/switchboard-0.44.0-macos-arm64.tar.gz"
      sha256 "f834d80deda3c4b06a030419cb57c6fb365b5bbc98fb981b2d4f4394857db41c"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.44.0/switchboard-0.44.0-macos-x64.tar.gz"
      sha256 "b413a4b8e274466db03289a7891cbb2f880dc2de74dc06a5cbb22133254fec20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.44.0/switchboard-0.44.0-linux-arm64.tar.gz"
      sha256 "5827ead75176dbef941b443c96665c46612d815e53d3be04eccd61ce9eab146f"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.44.0/switchboard-0.44.0-linux-x64.tar.gz"
      sha256 "4d6ffa98d7072ae19d7cfc3daa486637766eeb793f3c1f77e90b6ed6640a704d"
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
