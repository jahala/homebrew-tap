class Umbel < Formula
  desc "Run and steer coding agents from any vendor as workers over tmux"
  homepage "https://github.com/jahala/umbel"
  version "0.1.0"
  license "MIT"

  depends_on "jq"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/jahala/umbel/releases/download/v0.1.0/umbel-darwin-arm64.tar.gz"
      sha256 "6087e9ca1626a9df65b484e24ef7952cad3d008ab7f095a12c5d4b4a35641e64"
    end
    on_intel do
      url "https://github.com/jahala/umbel/releases/download/v0.1.0/umbel-darwin-x64.tar.gz"
      sha256 "2c60e247c43800f4ea1f9ba901548ccb8c38955bb3ddebc37bf1495748f6efca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jahala/umbel/releases/download/v0.1.0/umbel-linux-arm64.tar.gz"
      sha256 "ea9f398696c6042f01386d3b406d79d051fe4b8257d72b819c81baf4c086121b"
    end
    on_intel do
      url "https://github.com/jahala/umbel/releases/download/v0.1.0/umbel-linux-x64.tar.gz"
      sha256 "0869aa3d89cbf7facda276768a356a28742f5b312d4276713b6f5e1a6f157928"
    end
  end

  def install
    bin.install "umbel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/umbel --version")
  end
end
