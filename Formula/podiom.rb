class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.492"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.492/podiom_v0.1.492_darwin_arm64.tar.gz"
      sha256 "4cd3e867060752ea3a325592a23308fa028d25bb22790ced6b88fc6ba47ca59e"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.492/podiom_v0.1.492_darwin_amd64.tar.gz"
      sha256 "5e84ee6bb0b0d511bfa541c457499e1e911c711b6ce58d1bb487ceeee4296ebb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.492/podiom_v0.1.492_linux_arm64.tar.gz"
      sha256 "2d5aa4ef27e1f88118692ec5f626ee08d38bc0e5b64f04e7e9770da7188d579e"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.492/podiom_v0.1.492_linux_amd64.tar.gz"
      sha256 "e41dd46a3877bcf6a172f5d4ab604d869220e646274748d3e19028d6ad6323b4"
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
