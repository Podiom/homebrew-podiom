class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.591"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.591/podiom_v0.1.591_darwin_arm64.tar.gz"
      sha256 "2b5163ea2324c044de9337610d9ed23cb0d9a1c9ee68389fab4adbd26ced63f1"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.591/podiom_v0.1.591_darwin_amd64.tar.gz"
      sha256 "0070e21d2b661299c69c2788f0280603bfff1e17d2b180c0f9af0499f4d0e5e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.591/podiom_v0.1.591_linux_arm64.tar.gz"
      sha256 "35de9e34db7a68230e35281f9040f0706741ebf608216a1070a5da144eb03eb2"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.591/podiom_v0.1.591_linux_amd64.tar.gz"
      sha256 "7eba61533c0ba43e53eeed8ab76bce9cc476445582d9613c6b9d9df3deafc272"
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
