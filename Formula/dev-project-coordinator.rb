class DevProjectCoordinator < Formula
  desc "Local desk for AI agents: track projects as JSON with Analytics and Kanban views"
  homepage "https://github.com/M-Pineapple/Dev-Project-Coordinator"
  url "https://github.com/M-Pineapple/Dev-Project-Coordinator/releases/download/v2.0.2/dev-project-coordinator-v2.0.2-macos-universal.tar.gz"
  sha256 "b56f85baa5759dae5581832cd1085a99fc3501cfc8db7c299832205e6b405c56"
  license "Apache-2.0"
  version "2.0.2"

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
