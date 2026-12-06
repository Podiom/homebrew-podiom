class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.431"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.431/podiom_v0.1.431_darwin_arm64.tar.gz"
      sha256 "db567c2225cc37737b4d89868f189755c5f4da83f4b4aa9b58914fa7912308f9"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.431/podiom_v0.1.431_darwin_amd64.tar.gz"
      sha256 "a1f7822f860784f580ebd1fc2719a208f5ad57a946315af820c91e2b561412b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.431/podiom_v0.1.431_linux_arm64.tar.gz"
      sha256 "e5bc7e6cdac84a71eaa663183815ef5cc490649b16baa8f91e1379703fb4addf"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.431/podiom_v0.1.431_linux_amd64.tar.gz"
      sha256 "c435a2413c8d574693b92195a3456e1c521362e4ad9db5ea644a01dd956f5afb"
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
