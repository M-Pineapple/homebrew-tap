class WarpCommandRunner < Formula
  desc "Give any chat AI a real terminal via local stdio or loopback HTTP MCP"
  homepage "https://github.com/M-Pineapple/warp-command-runner"
  url "https://github.com/M-Pineapple/warp-command-runner/releases/download/v8.1.0/warp-command-runner-v8.1.0-macos-universal.tar.gz"
  sha256 "92371db8d528de653f19671c9b93f77ccce499c9e53107e56c22b2dd01b52917"
  license "MIT"
  version "8.1.0"

  depends_on macos: :ventura

  def install
    bin.install "warp-command-runner"
    bin.install "ConfigManager" => "warp-command-runner-config"
  end

  test do
    assert_match "8.1.0", shell_output("#{bin}/warp-command-runner --version")
  end
end
