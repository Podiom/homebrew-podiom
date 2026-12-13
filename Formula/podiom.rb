class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.450"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.450/podiom_v0.1.450_darwin_arm64.tar.gz"
      sha256 "1cb86ae69738fa8221015e4561dceb1ee13a9e89fb7ee612ec0a789c65300cf6"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.450/podiom_v0.1.450_darwin_amd64.tar.gz"
      sha256 "2e5ce97e4edce14e6d3c22a5b9fc8335ea676f9cce222774e96028f4e7a6396d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.450/podiom_v0.1.450_linux_arm64.tar.gz"
      sha256 "0712e6dad19a54327b4ff25def36d7e522a4a750447ab663a965000287bd8123"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.450/podiom_v0.1.450_linux_amd64.tar.gz"
      sha256 "2f9fd2f1a4f1a61fb5624fb4a1c763f6579f9627ed1d933bf32b37390015793f"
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
