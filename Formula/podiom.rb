class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.522"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.522/podiom_v0.1.522_darwin_arm64.tar.gz"
      sha256 "5e34146f131816d00b9acec7d78cd1cf8a3b70ff31bd312aa5c513478fd88ed8"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.522/podiom_v0.1.522_darwin_amd64.tar.gz"
      sha256 "360bf8cc4b0e0c2e3632543d01d8920a6834cdadc48cb04498923772b4fc1d5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.522/podiom_v0.1.522_linux_arm64.tar.gz"
      sha256 "554616d04ac21ecbfd495e16224d6a2bcba35355ebafb139da42a9e5c1110695"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.522/podiom_v0.1.522_linux_amd64.tar.gz"
      sha256 "b1cbdf09883eb622354fdad178f704821c729490783810d7dbf97da961ba23f6"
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
