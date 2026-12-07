class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.439"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.439/podiom_v0.1.439_darwin_arm64.tar.gz"
      sha256 "6e75598154830b65c55eb4d5ae580d70a5cf37f99c3ad6fc57d9d86a0d5b3401"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.439/podiom_v0.1.439_darwin_amd64.tar.gz"
      sha256 "5de249391fa8764768c5cfdc14d9c1be3a918b9bc5829775e0ba68ef085b5e44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.439/podiom_v0.1.439_linux_arm64.tar.gz"
      sha256 "b17a7328fc909c73db7bcbc20310081211ac7d3fe8c20deb78481085df68d84d"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.439/podiom_v0.1.439_linux_amd64.tar.gz"
      sha256 "5b92a5a02cc16834052447c290f1cf6707a1e4255c64d8474bc8a9cea05981e2"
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
