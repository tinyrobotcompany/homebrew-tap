# Written by Switchboard's release workflow for v0.57.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.57.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.57.0/switchboard-0.57.0-macos-arm64.tar.gz"
      sha256 "9946478fd16a89b41450e3557140f3e9e088ad654976f754c326f767d9ad8942"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.57.0/switchboard-0.57.0-macos-x64.tar.gz"
      sha256 "7ce8d8a38cfba757031eeed7e41796637795f581d47da766e41bfe1b950605d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.57.0/switchboard-0.57.0-linux-arm64.tar.gz"
      sha256 "606819324102e093560c77a18161d6e618aaa4ae988cca757791656ed187632f"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.57.0/switchboard-0.57.0-linux-x64.tar.gz"
      sha256 "23072293a9e13796ac347af6794379218e5e5d96cfe04e5dfecee87f51301974"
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
