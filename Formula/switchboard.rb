# Written by Switchboard's release workflow for v0.68.2; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.68.2"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.2/switchboard-0.68.2-macos-arm64.tar.gz"
      sha256 "9bd528f7f7b28db2ca3595b14813c3ff5e8202eb7fa96478efeb9d2109976d83"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.2/switchboard-0.68.2-macos-x64.tar.gz"
      sha256 "e3f8fe32c5e9467b107a7b025fee63e542024b180e59c07f77bf2e81a222911b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.2/switchboard-0.68.2-linux-arm64.tar.gz"
      sha256 "131082f548de19260c41ea510fe5f8ecfd4494fe09af8e3b962e8e94e91ff9fb"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.2/switchboard-0.68.2-linux-x64.tar.gz"
      sha256 "f2fcc415263152a7e735c06b200de281eb5a249a1eead55752ca848a98ddd15f"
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
