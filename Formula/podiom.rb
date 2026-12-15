class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.464"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.464/podiom_v0.1.464_darwin_arm64.tar.gz"
      sha256 "3c2d0b953bdc2ae3e5371e4ea3dc8cf5478d164f5b4b6c581d7a68c96d2eeb2b"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.464/podiom_v0.1.464_darwin_amd64.tar.gz"
      sha256 "e0a4029260a75e5e899991450b0220fccabe3e42f3122c2c7fba7106a105dca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.464/podiom_v0.1.464_linux_arm64.tar.gz"
      sha256 "547541abc8585b88b771299fcc5e9f81532e6a8a771a8ac1f7fb167f64b1f6c2"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.464/podiom_v0.1.464_linux_amd64.tar.gz"
      sha256 "72251f25b2482c442daff1fc0c7a940893111e8cf8d89a486d7eacefe33f3b4e"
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
