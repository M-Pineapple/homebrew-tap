class Seashell < Formula
  desc "MCP server bridging Wave Terminal with Claude Code and other MCP clients"
  homepage "https://github.com/M-Pineapple/seashell"
  url "https://github.com/M-Pineapple/seashell/releases/download/v2.2.6/seashell-v2.2.6-macos-universal.tar.gz"
  sha256 "276945fde0850323f5410ca39784da779151d9174ca61ce114eea7f21b79150b"
  license "MIT"
  version "2.2.6"

  depends_on macos: :ventura

  def install
    bin.install "seashell"
    bin.install "ConfigManager" => "seashell-config"
  end

  test do
    assert_path_exists bin/"seashell"
    assert_predicate bin/"seashell", :executable?
  end
end
