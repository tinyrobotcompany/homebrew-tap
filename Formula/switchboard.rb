# Written by Switchboard's release workflow for v0.58.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.58.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.58.0/switchboard-0.58.0-macos-arm64.tar.gz"
      sha256 "f335dca340cb3251a05285a77912cff1b9d52a2ff2d56353ae9907cf6f16cfb2"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.58.0/switchboard-0.58.0-macos-x64.tar.gz"
      sha256 "b3f434418faa53bc09e37e42f816115440ebbafbb5e6dbe4d4e0d66d02d95b6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.58.0/switchboard-0.58.0-linux-arm64.tar.gz"
      sha256 "6b700d3253c0318dd5967e82889f16279395ffc3df0defbbe119576bd78801d3"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.58.0/switchboard-0.58.0-linux-x64.tar.gz"
      sha256 "89e1806897643efe79ada89cc38a57b570a4b7cc7729780f741e9fd7a084e8ee"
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
