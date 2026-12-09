class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.445"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.445/podiom_v0.1.445_darwin_arm64.tar.gz"
      sha256 "971b94bf80a9121a422a2f543937f24d6a4ba38c41e1e015fc5fcda3b04ef632"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.445/podiom_v0.1.445_darwin_amd64.tar.gz"
      sha256 "d8023dbb5623651e3fef4547c81f2f6e307f0854b18d89dcc5ee71bf8b237742"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.445/podiom_v0.1.445_linux_arm64.tar.gz"
      sha256 "2cb25619bf49a8d1db998c88eb62ca7f6f8820934406f6a216f2d62149065711"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.445/podiom_v0.1.445_linux_amd64.tar.gz"
      sha256 "a24fc95647215668cdba9595d8b68e32cee283c67e646e853b3e0f94d82a2aa4"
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
