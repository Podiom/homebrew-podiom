class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.475"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.475/podiom_v0.1.475_darwin_arm64.tar.gz"
      sha256 "e4df5fc0ded85909b7b6bc4c951a6e198cd0017132e9fe6a139223005bffcec6"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.475/podiom_v0.1.475_darwin_amd64.tar.gz"
      sha256 "ad12af222d8d6b02b0e108b56c39751689d752095579d1b088d2d8001f81fa61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.475/podiom_v0.1.475_linux_arm64.tar.gz"
      sha256 "abf2f42277a88ec5d4900314e0bc527a82219e32c459e2c5d179f800413c294f"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.475/podiom_v0.1.475_linux_amd64.tar.gz"
      sha256 "0f8f70f8d86d605719db6c23fa90673903c540ab3d4d90ceefbc2e8fca39bde1"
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
