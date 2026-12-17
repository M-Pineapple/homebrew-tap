class CryptoAnalysisMcp < Formula
  desc "Crypto technical analysis MCP server with indicators and signals for 2,500+ coins"
  homepage "https://github.com/M-Pineapple/CryptoAnalysisMCP"
  url "https://github.com/M-Pineapple/CryptoAnalysisMCP/releases/download/v1.3.3/CryptoAnalysisMCP-v1.3.3-macos-universal.tar.gz"
  sha256 "e865ec476a03b90096526886c8ced780131e874710bd855e05796f94c7aefe85"
  license "MIT"
  version "1.3.3"

  depends_on macos: :ventura

  def install
    bin.install "CryptoAnalysisMCP"
  end

  test do
    assert_path_exists bin/"CryptoAnalysisMCP"
    assert_predicate bin/"CryptoAnalysisMCP", :executable?
  end
end
