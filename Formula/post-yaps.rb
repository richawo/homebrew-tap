class PostYaps < Formula
  desc "Draft, schedule and publish social posts from the terminal or an AI agent"
  homepage "https://post.yaps.ai"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/richawo/post-yaps/releases/download/v0.1.1/post-yaps-darwin-arm64.tar.gz"
      sha256 "d2af3d41e1d9cc1edf64df46eb802e8f5a423f4b2d80b2fb99d78d1cab0f50b9"
    end
    on_intel do
      url "https://github.com/richawo/post-yaps/releases/download/v0.1.1/post-yaps-darwin-x64.tar.gz"
      sha256 "8ddd0e4f54a2925cde12625ef3778072efb02f2f32d610ef4557188c39351a1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/richawo/post-yaps/releases/download/v0.1.1/post-yaps-linux-arm64.tar.gz"
      sha256 "c2a55b6be2d174e4820589b7b7ee9c766ba6b5fda44cf7e106fbba7294e250a1"
    end
    on_intel do
      url "https://github.com/richawo/post-yaps/releases/download/v0.1.1/post-yaps-linux-x64.tar.gz"
      sha256 "7f578030ea41c0314dbdf5da144918728aa5947387830f4eb77ff07e601b6503"
    end
  end

  def install
    bin.install "post-yaps"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/post-yaps --version")
  end
end
