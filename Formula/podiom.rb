class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.553"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.553/podiom_v0.1.553_darwin_arm64.tar.gz"
      sha256 "7b58eb137c2fb637b790e236b540ffd4770bf3cb892455cd1ac57744d357aaaa"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.553/podiom_v0.1.553_darwin_amd64.tar.gz"
      sha256 "54da8571d1dc1cb32c8775ab27ad7b64c92d04a09f09c9d7e414f90f49647e47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.553/podiom_v0.1.553_linux_arm64.tar.gz"
      sha256 "a3594d6fbbc404ee635d0eadb6eed38c01413e81b5f82e2251db3d17cbf1488b"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.553/podiom_v0.1.553_linux_amd64.tar.gz"
      sha256 "9eb87d5d3722f5c5cab593b1dd4f69de652a4a6d777b1140ac867712e044b06a"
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
