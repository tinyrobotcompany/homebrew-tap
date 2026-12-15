# Written by Switchboard's release workflow for v0.54.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.54.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.1/switchboard-0.54.1-macos-arm64.tar.gz"
      sha256 "70b7c7595f5e535bf5f01945f32df0a678aec514a331a00bafd1f791ea5e2056"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.1/switchboard-0.54.1-macos-x64.tar.gz"
      sha256 "a0e26e1bce6715f2a566f4ad9105cd4cb97fcbed3d017d9e4b8f3ad2a412c1f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.1/switchboard-0.54.1-linux-arm64.tar.gz"
      sha256 "61761eca3b3634ed9445e3c65fb798948c56b42ed7519753249ca16e56efb0f9"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.1/switchboard-0.54.1-linux-x64.tar.gz"
      sha256 "ac62c4d04bd0a0470c998e29dc09e153fc09102b1aeaef9f0be70e5b101f4ae9"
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
