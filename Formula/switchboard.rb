# Written by Switchboard's release workflow for v0.71.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.71.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.71.0/switchboard-0.71.0-macos-arm64.tar.gz"
      sha256 "3f4e7a394aa8e32b70c503d5a2f2fb134344f64a1300c59ec87607e1f504b2f2"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.71.0/switchboard-0.71.0-macos-x64.tar.gz"
      sha256 "1ed351cfdc3b734baa597985f6fdc7839ec8e2e6335736bba286c445d628564c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.71.0/switchboard-0.71.0-linux-arm64.tar.gz"
      sha256 "02afffedbb857395b31e7ffcc3e7c7c2ff85ba0245e0c75a1833a17b8eef7a98"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.71.0/switchboard-0.71.0-linux-x64.tar.gz"
      sha256 "71e570b8b56d7916601d1338b7b0d013f1e42a71aff7794797d6c770bce5c5de"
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
