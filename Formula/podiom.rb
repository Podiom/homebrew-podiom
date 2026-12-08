class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.442"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.442/podiom_v0.1.442_darwin_arm64.tar.gz"
      sha256 "ec03e028c1b88d0eca23948b0b94d14dc1a0a06e88f43834168f66eb84a1d07a"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.442/podiom_v0.1.442_darwin_amd64.tar.gz"
      sha256 "c8040a6857c88154b267d582369f6f4945844afdd652bd2d109085b6bff8215a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.442/podiom_v0.1.442_linux_arm64.tar.gz"
      sha256 "53576b8fe1e4bbb89897f6f9b2ae0dde5030ff1fba55ff942ad4e671914818cc"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.442/podiom_v0.1.442_linux_amd64.tar.gz"
      sha256 "ef55a2fd648de12d2249d62636c8e3b9e894881c287172f9e978d630abb5cede"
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
