class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.425"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.425/podiom_v0.1.425_darwin_arm64.tar.gz"
      sha256 "138f6790a4aa682ac4c3de1ad7ef56e9eb94da2ea59d455e9e4b67e2ed466706"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.425/podiom_v0.1.425_darwin_amd64.tar.gz"
      sha256 "0af1e991b49bf3f6f8a78337a164ba2fac6362397a067b51e94390482af36d5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.425/podiom_v0.1.425_linux_arm64.tar.gz"
      sha256 "659f235e873294d26feb096daa641a0bdab6eb164039e3c74a796ae53bde3de0"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.425/podiom_v0.1.425_linux_amd64.tar.gz"
      sha256 "b5c4ac3843a83fd81eeefd0a52c82cc8d6fbe7877ce1052aea2026f6f19c88f2"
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
