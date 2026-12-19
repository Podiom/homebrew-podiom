class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.483"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.483/podiom_v0.1.483_darwin_arm64.tar.gz"
      sha256 "00153bb3a66b39fcafeeca9247aab9f93fe0e10f5d10e9de293e35a0a52b217e"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.483/podiom_v0.1.483_darwin_amd64.tar.gz"
      sha256 "56c2a56e26a2465aa60db6e782a8d76eabbdbb7e8278bc11f83d5a9eae925138"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.483/podiom_v0.1.483_linux_arm64.tar.gz"
      sha256 "257620df3a0bd7b925412b4a6d2f9c34e998f124e88f7531721a13bb3df6c8de"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.483/podiom_v0.1.483_linux_amd64.tar.gz"
      sha256 "40735cda7cbc17a15a30755751acf1d814e1c652c3cb3e3dfe6060160d9a7df3"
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
