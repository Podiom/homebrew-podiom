class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.462"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.462/podiom_v0.1.462_darwin_arm64.tar.gz"
      sha256 "5d5d465293f3e843844d4e5720fe59c25a58b0c82e11e87edb7f4cbf5dc6de07"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.462/podiom_v0.1.462_darwin_amd64.tar.gz"
      sha256 "164247a86e03265c0523278bb8fae77ca4c3d52eca86d354d1480b20d807027e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.462/podiom_v0.1.462_linux_arm64.tar.gz"
      sha256 "110c6131f388f342e27a80775e675b1b38c7aac64a26785736c995b3fe62c157"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.462/podiom_v0.1.462_linux_amd64.tar.gz"
      sha256 "5cc3f057407f6a5ad8ddb1918b64bd249317e974e00535919b8be1484bda7595"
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
