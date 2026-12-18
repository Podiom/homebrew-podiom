class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.474"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.474/podiom_v0.1.474_darwin_arm64.tar.gz"
      sha256 "afa39056583ede52c515210a739f87bc4c22212ebed19317f8d35ac0dafae632"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.474/podiom_v0.1.474_darwin_amd64.tar.gz"
      sha256 "5489dae91230061b4c41b3ee013b96d426277e06ef766f0cd2b01eeb0005ec18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.474/podiom_v0.1.474_linux_arm64.tar.gz"
      sha256 "10d014ea645123a454a8fe96ffa87cbf85a129ed8fa0ff61b09ca334cb923d38"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.474/podiom_v0.1.474_linux_amd64.tar.gz"
      sha256 "db09fc4d45c619edc4a1412c9696ba02526eae5afb31ef6363d8e57c6b77a5dc"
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
