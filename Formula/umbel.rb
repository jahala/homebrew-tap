class Umbel < Formula
  desc "Run and steer coding agents from any vendor as workers over tmux"
  homepage "https://github.com/jahala/umbel"
  version "0.3.0"
  license "MIT"

  depends_on "jq"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/jahala/umbel/releases/download/v0.3.0/umbel-darwin-arm64.tar.gz"
      sha256 "c3b3f4f8a5ba2559845f9cb46636f06b4ce4422c0b91fc1aba1f051fd5e7cfd0"
    end
    on_intel do
      url "https://github.com/jahala/umbel/releases/download/v0.3.0/umbel-darwin-x64.tar.gz"
      sha256 "42451da66095387a845c224c79a3805844cd8d26746a764284224242a1e454af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jahala/umbel/releases/download/v0.3.0/umbel-linux-arm64.tar.gz"
      sha256 "7e32b1277ef614e046a3686b6f8c5091880297ece0d2397856beeb09a2aac0f3"
    end
    on_intel do
      url "https://github.com/jahala/umbel/releases/download/v0.3.0/umbel-linux-x64.tar.gz"
      sha256 "4662b39df2dcd4531a141c16f0c9144e65f223076e5a084aed9712f02c7c3724"
    end
  end

  def install
    bin.install "umbel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/umbel --version")
  end
end
