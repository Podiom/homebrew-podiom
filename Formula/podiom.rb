class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.534"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.534/podiom_v0.1.534_darwin_arm64.tar.gz"
      sha256 "2d414b9d121bd570bad5b432b7c94e69f1f9b24fb4213503b742193585069797"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.534/podiom_v0.1.534_darwin_amd64.tar.gz"
      sha256 "62d416ab18f0d12b1cf1495515f0fe19740795e42c033e441afc91437d41a8c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.534/podiom_v0.1.534_linux_arm64.tar.gz"
      sha256 "1ec4582e70a85f7d8bd8aa65b13712f69e0c62f1cc9f7ad318c51e4f699f0ce0"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.534/podiom_v0.1.534_linux_amd64.tar.gz"
      sha256 "5a7c3ff733c93ef1ca9a510f10fdec2d65fba3c4678ad9bb38affe647c5f4b43"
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
