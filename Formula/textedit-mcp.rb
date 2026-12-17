class TexteditMcp < Formula
  desc "Swift MCP server for creating formatted RTF documents via native Apple TextEdit APIs"
  homepage "https://github.com/M-Pineapple/TextEdit-MCP"
  url "https://github.com/M-Pineapple/TextEdit-MCP/releases/download/v1.0.2/textedit-mcp-v1.0.2-macos-universal.tar.gz"
  sha256 "de4dcd4f4eafa89a926627be1a9ae0c437e0f45b372e79a7a2d4446376324e81"
  license "MIT"
  version "1.0.2"

  depends_on macos: :monterey

  def install
    bin.install "textedit-mcp"
  end

  test do
    assert_path_exists bin/"textedit-mcp"
    assert_predicate bin/"textedit-mcp", :executable?
  end
end
