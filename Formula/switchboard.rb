# Written by Switchboard's release workflow for v0.39.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.39.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.39.0/switchboard-0.39.0-macos-arm64.tar.gz"
      sha256 "c0a0e8a7d830f44935fc7c6c6503620b0c769874af0e178dbdf5c3f00544351d"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.39.0/switchboard-0.39.0-macos-x64.tar.gz"
      sha256 "e97936ec51f15df96661006708e2af64d521857426074de365262651f6172814"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.39.0/switchboard-0.39.0-linux-arm64.tar.gz"
      sha256 "4fd1d96b6bb4f100d4d9a241d5f335ce1e371e82aa4a146746c500694fed4a59"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.39.0/switchboard-0.39.0-linux-x64.tar.gz"
      sha256 "101caf86244566f74d6b677b11d81e1fca7bf296c3504fab72ddc2fc21861947"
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
