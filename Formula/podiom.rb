class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.428"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.428/podiom_v0.1.428_darwin_arm64.tar.gz"
      sha256 "21a81a0323e17698d0885152a163703068d0c1620416f59783f52b9df619382c"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.428/podiom_v0.1.428_darwin_amd64.tar.gz"
      sha256 "c01af80c76138b2393f3b4699845ced00cc73242f1a95a8667a4a735ec726ad8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.428/podiom_v0.1.428_linux_arm64.tar.gz"
      sha256 "8b6865ce6a771172f9885c7e57c8c713f7e19730226743b3bdace6ebd0085809"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.428/podiom_v0.1.428_linux_amd64.tar.gz"
      sha256 "e8aa94ca968a912112166e3d372607047b3871dee11e3ce9f414384756c2072e"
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
