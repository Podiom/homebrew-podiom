class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.602"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.602/podiom_v0.1.602_darwin_arm64.tar.gz"
      sha256 "6d8502a903a65592db506266f3d5ba4cc21c67aa781303c4f4aebcab18ff51e1"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.602/podiom_v0.1.602_darwin_amd64.tar.gz"
      sha256 "e06a1481c1c60a4e508974d84f5ececb7a6d63a5f51fd2ad838b80c57e15d2fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.602/podiom_v0.1.602_linux_arm64.tar.gz"
      sha256 "a80812332efa9737c2b39d91e817ef4e8e9de232f22efb7b404fed70ee762573"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.602/podiom_v0.1.602_linux_amd64.tar.gz"
      sha256 "d9947a7c1cb2dde899de4b7d0c8a24c1cd6b71426f07571101bcfd04cba34829"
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
