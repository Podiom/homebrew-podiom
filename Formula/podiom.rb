class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.423"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.423/podiom_v0.1.423_darwin_arm64.tar.gz"
      sha256 "bfdcea3c5bf2216d1c226200c74b789af6e017db115a00c97ec6f8d30a554073"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.423/podiom_v0.1.423_darwin_amd64.tar.gz"
      sha256 "86c81a8f5c10754719de6d321b824820d19fa6836ae14f0a224038d165c4d6ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.423/podiom_v0.1.423_linux_arm64.tar.gz"
      sha256 "004e7bed4aea2160317bb50d1f2ca53fb757fbeecfa779dae977392a01e2327d"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.423/podiom_v0.1.423_linux_amd64.tar.gz"
      sha256 "781e382eb9456a2a3255516e51501cffdf7c1b149b1212c9aaf8a1847dc8f5b4"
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
