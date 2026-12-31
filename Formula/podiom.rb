class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.582"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.582/podiom_v0.1.582_darwin_arm64.tar.gz"
      sha256 "b154a55d451f79e47dc89afe6c7ba01261f780fd72d9e6556374c528db2d8c6d"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.582/podiom_v0.1.582_darwin_amd64.tar.gz"
      sha256 "7597242b25d8a2059754f21f000779c4b880d5f9e214c088bd7abeb3f1464cc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.582/podiom_v0.1.582_linux_arm64.tar.gz"
      sha256 "8d8ea786b2fb4a056fc62867625c25714f25f37538953b5631fea8e7f694aea1"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.582/podiom_v0.1.582_linux_amd64.tar.gz"
      sha256 "3710cb6302a2d9983293be4fe378b8cc819ced2561dc8e7e999e5b27dedbfbd5"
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
