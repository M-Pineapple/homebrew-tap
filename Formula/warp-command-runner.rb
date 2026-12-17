class WarpCommandRunner < Formula
  desc "Give any chat AI a real terminal via local stdio or loopback HTTP MCP"
  homepage "https://github.com/M-Pineapple/warp-command-runner"
  url "https://github.com/M-Pineapple/warp-command-runner/releases/download/v8.0.5/warp-command-runner-v8.0.5-macos-universal.tar.gz"
  sha256 "ba32d90183e7bd3434428869c9b0869d1a77c4236ece93ea061e7f536d8cf2f5"
  license "MIT"
  version "8.0.5"

  depends_on macos: :ventura

  def install
    bin.install "warp-command-runner"
    bin.install "ConfigManager" => "warp-command-runner-config"
  end

  test do
    assert_match "8.0.5", shell_output("#{bin}/warp-command-runner --version")
  end
end
