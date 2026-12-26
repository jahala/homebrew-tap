class Umbel < Formula
  desc "Run and steer coding agents from any vendor as workers over tmux"
  homepage "https://github.com/jahala/umbel"
  version "0.2.0"
  license "MIT"

  depends_on "jq"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/jahala/umbel/releases/download/v0.2.0/umbel-darwin-arm64.tar.gz"
      sha256 "19f0505daefb7501ec96aa9143ceeb09ebec321b9d1f6c5165e6c7d768d31b63"
    end
    on_intel do
      url "https://github.com/jahala/umbel/releases/download/v0.2.0/umbel-darwin-x64.tar.gz"
      sha256 "11947afbfa7364a3653ec6db65270c2721678ca4083ce7e87a907ad801f9e104"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jahala/umbel/releases/download/v0.2.0/umbel-linux-arm64.tar.gz"
      sha256 "aedf4cbbe6c2ecb158a294631b394c1fa13e36f44e0fee5de5797463de2ce7b2"
    end
    on_intel do
      url "https://github.com/jahala/umbel/releases/download/v0.2.0/umbel-linux-x64.tar.gz"
      sha256 "8c5e3faa6a9e8fc501734ce9a69414c2872135ef5fb3c5ae3e2b45cffd78485f"
    end
  end

  def install
    bin.install "umbel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/umbel --version")
  end
end
