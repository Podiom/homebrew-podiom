class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.484"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.484/podiom_v0.1.484_darwin_arm64.tar.gz"
      sha256 "3db5ca435b3b8a52a53c897a6bf67af1c9d64ecbcea1d9ce92c9717698fe98ab"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.484/podiom_v0.1.484_darwin_amd64.tar.gz"
      sha256 "a244c9488b4a11b8e535c74ea318389435b7939446e9fd639b14813b74abc00d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.484/podiom_v0.1.484_linux_arm64.tar.gz"
      sha256 "bd856be40e2647c9557e6d3ef709a4311dd18a791bd705421cbdc5ae8b8b5406"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.484/podiom_v0.1.484_linux_amd64.tar.gz"
      sha256 "0563728b19a40cd293c61aad7995a33a64810215288a7894ae94c3a025004f36"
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
