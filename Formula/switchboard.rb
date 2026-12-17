# Written by Switchboard's release workflow for v0.65.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.65.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.65.0/switchboard-0.65.0-macos-arm64.tar.gz"
      sha256 "de18b2356d5f0e77adfb5caf68db8b0f9b98953fd4f12e8795f4ee0aebda3a69"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.65.0/switchboard-0.65.0-macos-x64.tar.gz"
      sha256 "506f72bb4ff780e13e77c47190ef12e2d369e3efd5d8964de67ea7f48cf0c992"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.65.0/switchboard-0.65.0-linux-arm64.tar.gz"
      sha256 "7a60688542665cbe6b833a9117e2b7928bf2a514d69a678c903f0f1295f908f6"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.65.0/switchboard-0.65.0-linux-x64.tar.gz"
      sha256 "95b515859d9f061c659212d55bda45bfba6a23a51882fe2b2250aaa13e8f5bca"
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
