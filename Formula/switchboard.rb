# Written by Switchboard's release workflow for v0.43.0; do not edit by hand.
class Switchboard < Formula
  desc "Local dashboard for your Claude Code and Codex sessions"
  homepage "https://github.com/tinyrobotcompany/Switchboard"
  version "0.43.0"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.43.0/switchboard-0.43.0-macos-arm64.tar.gz"
      sha256 "df3ef6b4228fdc489f86d83d016f15b9c97542b6b269732f062152c6d41ff651"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.43.0/switchboard-0.43.0-macos-x64.tar.gz"
      sha256 "a99ea6c61bdc55d531f55237e4f4706c188be7f6fd57bad921cc77d5fce2573a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.43.0/switchboard-0.43.0-linux-arm64.tar.gz"
      sha256 "56d83d350313c037d9b6fda0e492627bca53c6c7d718e09fc906abb78e2cd918"
    end
    on_intel do
      url "https://github.com/tinyrobotcompany/Switchboard/releases/download/v0.43.0/switchboard-0.43.0-linux-x64.tar.gz"
      sha256 "32d5dc7e13b6d46d4e0658c4fe2ed2bff0f11ce59f3d4588902b7ea29b9647f2"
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
