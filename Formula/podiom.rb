class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.493"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.493/podiom_v0.1.493_darwin_arm64.tar.gz"
      sha256 "ce5e5c0864a04d8934f5afec9a7a9e2f1fd44408feca73c91c6db4ff138d8d26"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.493/podiom_v0.1.493_darwin_amd64.tar.gz"
      sha256 "f86d37d97c060be86aa63a03e0f2adbfed6195b5c6472b15b750f5d4ce7df1ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.493/podiom_v0.1.493_linux_arm64.tar.gz"
      sha256 "2febd3d7aefba72894e29b0e4b8f6c879aa1a311977aa424a5bfd992cfef78bf"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.493/podiom_v0.1.493_linux_amd64.tar.gz"
      sha256 "77f68574e968df25e988787a78feb872ef6ad81567356103d0d77379b67276bd"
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
