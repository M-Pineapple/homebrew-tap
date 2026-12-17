class DevProjectCoordinator < Formula
  desc "Local desk for AI agents: track projects as JSON with Analytics and Kanban views"
  homepage "https://github.com/M-Pineapple/Dev-Project-Coordinator"
  url "https://github.com/M-Pineapple/Dev-Project-Coordinator/releases/download/v2.1.0/dev-project-coordinator-v2.1.0-macos-universal.tar.gz"
  sha256 "124ffb212646286a9074a4e7001ea61f1d435511348e3685ecd26829cc76cd12"
  license "Apache-2.0"
  version "2.1.0"

  depends_on macos: :ventura

  def install
    bin.install "project-coordinator"
    bin.install "dpc"
  end

  test do
    assert_path_exists bin/"project-coordinator"
    assert_path_exists bin/"dpc"
    assert_predicate bin/"project-coordinator", :executable?
  end
end
