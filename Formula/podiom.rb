class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.435"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.435/podiom_v0.1.435_darwin_arm64.tar.gz"
      sha256 "a40d0e72ca592c610f121e1cd8fb94f1c153dc76117e33a8a614b8f25e2b2a0b"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.435/podiom_v0.1.435_darwin_amd64.tar.gz"
      sha256 "b41b5eb68e1391661795b8465810567be27bdae6a17d152fb9ce1f94ad026a7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.435/podiom_v0.1.435_linux_arm64.tar.gz"
      sha256 "bd9af18d36539a3cd814e12ba2abd6c70e23d01807c3c55afe5785b3b676e2d4"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.435/podiom_v0.1.435_linux_amd64.tar.gz"
      sha256 "0e00896c9e938b65bac2c451300cb44c88b84ef6e1ba8f89c954405e8f9c9330"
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
