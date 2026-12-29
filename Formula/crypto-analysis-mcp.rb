class CryptoAnalysisMcp < Formula
  desc "Crypto technical analysis MCP server with indicators and signals for 2,500+ coins"
  homepage "https://github.com/M-Pineapple/CryptoAnalysisMCP"
  url "https://github.com/M-Pineapple/CryptoAnalysisMCP/releases/download/v1.3.5/CryptoAnalysisMCP-v1.3.5-macos-universal.tar.gz"
  sha256 "6eec95c41712c694fc3da0fb25a9757d785816bcdc4659847a45220276402a14"
  license "MIT"
  version "1.3.5"

  depends_on macos: :ventura

  def install
    bin.install "CryptoAnalysisMCP"
  end

  test do
    assert_path_exists bin/"CryptoAnalysisMCP"
    assert_predicate bin/"CryptoAnalysisMCP", :executable?
    assert_match version.to_s, shell_output("#{bin}/CryptoAnalysisMCP --version")
  end
end
