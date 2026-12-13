class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.453"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.453/podiom_v0.1.453_darwin_arm64.tar.gz"
      sha256 "c9ffa1111dee6050d5f8d88975ddf55d5feab66abc36dd7983ba0079a812c5e8"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.453/podiom_v0.1.453_darwin_amd64.tar.gz"
      sha256 "fead71853bf5b51c48bf6e18b7adeb4547e5019be2fc9d99e33c5eeaba17acd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.453/podiom_v0.1.453_linux_arm64.tar.gz"
      sha256 "de57756392022df8859a3ca6db78e0d354b6662fabcd1f8973710a7d81463911"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.453/podiom_v0.1.453_linux_amd64.tar.gz"
      sha256 "4a5dc1ffad841d3179e2dcbc12c914058be497c234bd9ad2d3d5f191b0246073"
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
