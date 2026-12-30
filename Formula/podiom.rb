class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.572"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.572/podiom_v0.1.572_darwin_arm64.tar.gz"
      sha256 "5f4259f9b39b0b67323f6f68542c640c149174077c89bd9772458518139c19fe"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.572/podiom_v0.1.572_darwin_amd64.tar.gz"
      sha256 "ccba4b200cc6e23bc38b35bd3a6934a5ff39abd90e7ac273cc6c7caaee15f618"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.572/podiom_v0.1.572_linux_arm64.tar.gz"
      sha256 "5ecfc323ccc3c0bb79926bff787f07c6e3f15e71d9027ba9c6d0ec2fc99f3b2d"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.572/podiom_v0.1.572_linux_amd64.tar.gz"
      sha256 "c9659e0e07501441434e5224e00d359be43523517f83b6a243257a248256ab57"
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
