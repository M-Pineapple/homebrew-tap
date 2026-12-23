class CryptoAnalysisMcp < Formula
  desc "Crypto technical analysis MCP server with indicators and signals for 2,500+ coins"
  homepage "https://github.com/M-Pineapple/CryptoAnalysisMCP"
  url "https://github.com/M-Pineapple/CryptoAnalysisMCP/releases/download/v1.3.4/CryptoAnalysisMCP-v1.3.4-macos-universal.tar.gz"
  sha256 "a44615eaf083d8aaf4279fb5dabaef3da1357494777228e170db8cfdeab23c8d"
  license "MIT"
  version "1.3.4"

  depends_on macos: :ventura

  def install
    bin.install "CryptoAnalysisMCP"
  end

  test do
    assert_path_exists bin/"CryptoAnalysisMCP"
    assert_predicate bin/"CryptoAnalysisMCP", :executable?
  end
end
