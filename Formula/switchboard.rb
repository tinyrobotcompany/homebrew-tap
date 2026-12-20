# Written by Switchboard's release workflow for v0.68.3; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.68.3"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.3/switchboard-0.68.3-macos-arm64.tar.gz"
      sha256 "1c40bfd1d7459afdea6985cdc269fd7b3cd3b7c9593190b7914065780784cbcf"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.3/switchboard-0.68.3-macos-x64.tar.gz"
      sha256 "6b8691c6709c315fea7784c72e46dddb703349f966da33e20a17fbd54eff7df0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.3/switchboard-0.68.3-linux-arm64.tar.gz"
      sha256 "eedc987bbc07f2f3393215649c6f8fae4ce01aa2990b5bb76c0936b259474d7e"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.68.3/switchboard-0.68.3-linux-x64.tar.gz"
      sha256 "46fb56c11d48a11199135424b33973882eb6bcd9407a4fac6129b973bd6b2e90"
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
