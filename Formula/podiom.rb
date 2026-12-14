class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.454"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.454/podiom_v0.1.454_darwin_arm64.tar.gz"
      sha256 "d4e02603499280d374c67d85d69f086d3efdd5af7fe2d17446ef33f84d61f7ed"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.454/podiom_v0.1.454_darwin_amd64.tar.gz"
      sha256 "021a5b7dc8f667ff546604e4f5264b4838b123dde1d5ea59246077c03754b24f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.454/podiom_v0.1.454_linux_arm64.tar.gz"
      sha256 "8284735f8db4f7e66bf828eedb097e0ceb10396c9a5058d955040654d00de03a"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.454/podiom_v0.1.454_linux_amd64.tar.gz"
      sha256 "9b1df608da36a4efb19c473f3d3cbc40cf979718a40f79f6dc6105592338a6ad"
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
