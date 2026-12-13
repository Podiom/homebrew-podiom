class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.451"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.451/podiom_v0.1.451_darwin_arm64.tar.gz"
      sha256 "2a1036e106f1bfa2e1ea027e8c35484f6ae7b3d9a47f50ac0206ed2e66d9950b"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.451/podiom_v0.1.451_darwin_amd64.tar.gz"
      sha256 "26fe423b5f87b8932361b51327ee8f22ccb33823f9f5eb54f07114f7ac463f6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.451/podiom_v0.1.451_linux_arm64.tar.gz"
      sha256 "cb30f867b6250c1b73d5e273bb960e692a259977696868d6eab49bf3d3a11fb5"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.451/podiom_v0.1.451_linux_amd64.tar.gz"
      sha256 "a719d2349cf4823cf46cb2e4513dfd8893d536c145871dd3bc681743d3c9c93d"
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
