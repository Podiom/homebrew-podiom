class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.459"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.459/podiom_v0.1.459_darwin_arm64.tar.gz"
      sha256 "f0e11d1bafc1a0f9c248001308ea0087e45df4f8f2a1e65ee4807b227affcbe4"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.459/podiom_v0.1.459_darwin_amd64.tar.gz"
      sha256 "799de3a7337e1478c5b269db184e09ecf2c8eba39570f4e72eb8f0909c02f1c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.459/podiom_v0.1.459_linux_arm64.tar.gz"
      sha256 "618112b88f9fe103dbbd01e9c19dc7bfc8be8fd1dabcf8ee94f9f2644dd36472"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.459/podiom_v0.1.459_linux_amd64.tar.gz"
      sha256 "4542d9b337592ec85e69a3a41248c3401d3e8959d9b27a85252d4f9d13c31bd1"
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
