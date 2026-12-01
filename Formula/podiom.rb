class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.429"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.429/podiom_v0.1.429_darwin_arm64.tar.gz"
      sha256 "de040529958657e1a9ec35a564bd28bea6aaf71804da20c1efa6aa0d37b51858"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.429/podiom_v0.1.429_darwin_amd64.tar.gz"
      sha256 "178f08f078844dbe61b551ec6b48387d21f7aaa1b4a4334666beb5390f6c6622"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.429/podiom_v0.1.429_linux_arm64.tar.gz"
      sha256 "fa13d992d086d862e029ac65957772b7ec6a43996784edf9a3da2a71c0e99e64"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.429/podiom_v0.1.429_linux_amd64.tar.gz"
      sha256 "b352116141766d05370a5862b50ce9cf808cbb602879986d65ffa5bc858f4730"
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
