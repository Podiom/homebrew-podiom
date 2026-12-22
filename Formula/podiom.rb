class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.514"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.514/podiom_v0.1.514_darwin_arm64.tar.gz"
      sha256 "7fc0a7a3009d3df99585a2e06982d5433a2c71bfcd3070f28c610b9df4118da9"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.514/podiom_v0.1.514_darwin_amd64.tar.gz"
      sha256 "4b5231ac618cb7aae31679f5e9c913befcbdcc6cee5078923c4ac5d6a0f27476"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.514/podiom_v0.1.514_linux_arm64.tar.gz"
      sha256 "cea4c564306a5224e16b56242aba431507b8616d9e1ec2bc51726912a1f5664f"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.514/podiom_v0.1.514_linux_amd64.tar.gz"
      sha256 "31dfbf00c13df262bf9669049cb2ad420756236808d3736c325aa06e433b0b73"
    end
  end

  def install
    bin.install "podiom"
    bin.install "podiomd"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/podiom --version")
    assert_match "v#{version}", shell_output("#{bin}/podiomd --version")
  end
end
