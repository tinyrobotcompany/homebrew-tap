# Written by Switchboard's release workflow for v0.37.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.37.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.37.0/switchboard-0.37.0-macos-arm64.tar.gz"
      sha256 "9042acc36a33c885cfa37c712b49466898b66e62776844572bbf619f464627de"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.37.0/switchboard-0.37.0-macos-x64.tar.gz"
      sha256 "9e6870b3fe821804a77b47e0ee6fc51137a1eb2971ca2c917436e415e894d250"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.37.0/switchboard-0.37.0-linux-arm64.tar.gz"
      sha256 "a0b223045af84fe3a659ca492a9fe7fe068d6c367803df4d5857a82540d998c6"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.37.0/switchboard-0.37.0-linux-x64.tar.gz"
      sha256 "3304db9caa697fedc39bdf87af4d1850d46a4b697f240d72cd4f5b07bed424c6"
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
