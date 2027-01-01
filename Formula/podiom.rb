class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.586"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.586/podiom_v0.1.586_darwin_arm64.tar.gz"
      sha256 "f14aa903111af2430c095fcaffda5f95518df5a7b81a5bb38643730b7916fcfb"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.586/podiom_v0.1.586_darwin_amd64.tar.gz"
      sha256 "910cf432889b4ec28ef669fbe1e37fdd7b98a64eab6011246fa806edd5b84997"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.586/podiom_v0.1.586_linux_arm64.tar.gz"
      sha256 "ad81ddd1dbe1e562a7c0f4d4e374082fc87ceb5f15ee0d763a5624567b146096"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.586/podiom_v0.1.586_linux_amd64.tar.gz"
      sha256 "9b74ab76a49432eb5d544bcb9095da57c969440f7cb2f414d39ee355071b2891"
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
