class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.548"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.548/podiom_v0.1.548_darwin_arm64.tar.gz"
      sha256 "2a434576a4e8e1bf86de5541c5ad59f8949bd6d4a9613d5462f015c8d5f738d0"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.548/podiom_v0.1.548_darwin_amd64.tar.gz"
      sha256 "ac31b01b9c5400191c1ae2324c26b34ec8c8d05c656f103b5be6ef2b02f6c8b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.548/podiom_v0.1.548_linux_arm64.tar.gz"
      sha256 "acae32c0f619fbf80bfa253583f86e9065842481387cc8ea1ef297f334bcb1f7"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.548/podiom_v0.1.548_linux_amd64.tar.gz"
      sha256 "6b74981a458ce181dc4dbfeb44d0f1d82a4cdbc591c2ab8aa3d713977320bcf6"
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
