class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.443"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.443/podiom_v0.1.443_darwin_arm64.tar.gz"
      sha256 "0f8c5760e485a6626d1f7f53c9efccc0f0ffdd6d2785b2032b6ae75faf1dc5f2"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.443/podiom_v0.1.443_darwin_amd64.tar.gz"
      sha256 "eeed92b79737bf3df6262839f23a290468abd83219d0369a19ee1b66768d9c86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.443/podiom_v0.1.443_linux_arm64.tar.gz"
      sha256 "1f9081d110874660a2552a8682d33e0020761e5cc253d6a55373ad62d1ba4743"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.443/podiom_v0.1.443_linux_amd64.tar.gz"
      sha256 "f76b4a14d6c712ec8fe9dfc57d56fa1451e66ef092504117bb86596573764e83"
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
