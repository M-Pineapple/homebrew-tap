class MacpGuard < Formula
  desc "Mac-native security protection for Claude Desktop MCPs"
  homepage "https://github.com/M-Pineapple/macp-guard-"
  url "https://github.com/M-Pineapple/macp-guard-/archive/d633929d1c1e088b5b1c97c3fb1b36b06bb7a103.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"
  version "0.3.0"
  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/macp-guard"
  end

  service do
    run [opt_bin/"macp-guard", "monitor", "--daemon"]
    keep_alive true
    log_path var/"log/macp-guard.log"
    error_log_path var/"log/macp-guard-error.log"
  end

  def post_install
    (var/"log").mkpath
  end

  test do
    system "#{bin}/macp-guard", "--version"
  end

  def caveats
    <<~EOS
      To get started with MaCP Guard:
        macp-guard setup

      To start the background service:
        brew services start macp-guard

      To stop the background service:
        brew services stop macp-guard

      For more information:
        macp-guard --help
    EOS
  end
end
