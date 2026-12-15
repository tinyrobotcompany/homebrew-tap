# Written by Switchboard's release workflow for v0.54.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.54.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.0/switchboard-0.54.0-macos-arm64.tar.gz"
      sha256 "dc873769b0fdd6d372e78d49f8d4ce54929ce42ff7d7740a4b01b2f648b7038a"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.0/switchboard-0.54.0-macos-x64.tar.gz"
      sha256 "fb5b63b65e26456e4d3d3bd5483a7bceee19e99a5856c3a49c5c1d7339cde781"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.0/switchboard-0.54.0-linux-arm64.tar.gz"
      sha256 "2f1c66bac2d572884434d4d2b05982a8864a1e54beabb5a67902d1cf0987a6d9"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.54.0/switchboard-0.54.0-linux-x64.tar.gz"
      sha256 "2e5ee19991e70ebd125ca5f4b9b8c608d70933a62aa9da8c49a7e481c02eb55c"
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
