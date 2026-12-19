class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.482"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.482/podiom_v0.1.482_darwin_arm64.tar.gz"
      sha256 "28cd20abceef7d20e2a6d5cbc4e6c491d20de39aa3adfc68901667067752d64f"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.482/podiom_v0.1.482_darwin_amd64.tar.gz"
      sha256 "e8029d03c0327e97a3a832ea460070a233815c1338d14ae8cc09ffa9b684796f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.482/podiom_v0.1.482_linux_arm64.tar.gz"
      sha256 "9d32e9a3a3dcfae531543d2002b685ba9047f0a0e41935dfb8e307da53ba5f4c"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.482/podiom_v0.1.482_linux_amd64.tar.gz"
      sha256 "8a1eb6719c8455daba81bc7554f938eaf3bf9e78044cb93237b706131d37012f"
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
