# Written by Switchboard's release workflow for v0.49.1; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.49.1"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.1/switchboard-0.49.1-macos-arm64.tar.gz"
      sha256 "209941482058cbfc2dd3baaca926ee8af9f603d577151a79f8caa34a24dfdc09"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.1/switchboard-0.49.1-macos-x64.tar.gz"
      sha256 "15cad0dab22dda3f3f3d133c0c3558cc3f23539ed0ce9639e9bb440788284ebe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.1/switchboard-0.49.1-linux-arm64.tar.gz"
      sha256 "d340f74ffbcfdc38159105232157cb6ed0e89ecd9762e7925ef41231ca896875"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.49.1/switchboard-0.49.1-linux-x64.tar.gz"
      sha256 "7c8fd5e2e72b7740858688b0bb222cc251cce856b55d8cfa776e7e10bf1601d0"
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
