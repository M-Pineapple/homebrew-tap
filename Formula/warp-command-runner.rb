class WarpCommandRunner < Formula
  desc "Give any chat AI a real terminal via local stdio or loopback HTTP MCP"
  homepage "https://github.com/M-Pineapple/warp-command-runner"
  url "https://github.com/M-Pineapple/warp-command-runner/releases/download/v8.1.1/warp-command-runner-v8.1.1-macos-universal.tar.gz"
  sha256 "332b0a7a1b6e85f390227f9663958297adf2b9046e70a5e88ca7695176642b86"
  license "MIT"
  version "8.1.1"

  depends_on macos: :ventura

  def install
    bin.install "warp-command-runner"
    bin.install "ConfigManager" => "warp-command-runner-config"
  end

  test do
    assert_match "8.1.1", shell_output("#{bin}/warp-command-runner --version")
  end
end
