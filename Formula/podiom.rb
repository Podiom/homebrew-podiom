class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.449"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.449/podiom_v0.1.449_darwin_arm64.tar.gz"
      sha256 "6e45099b4c41d539d12e92953adc6908302665655ecf040a4f5709e191a096cf"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.449/podiom_v0.1.449_darwin_amd64.tar.gz"
      sha256 "72ddeb93c517f35e52c6d23a6916afcd6c547ac771160d6d4092c5adf835e319"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.449/podiom_v0.1.449_linux_arm64.tar.gz"
      sha256 "e3d75adf14c9b953757d62792d126c1efa1b4ec8b9ecbc3a65bbd211f497a429"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.449/podiom_v0.1.449_linux_amd64.tar.gz"
      sha256 "f9b7249aa0aba15d7ae5172b28f69f32d5187f0bd85c9c4573307e398c69ab70"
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
