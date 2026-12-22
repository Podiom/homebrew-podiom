class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.511"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.511/podiom_v0.1.511_darwin_arm64.tar.gz"
      sha256 "299957f59304f4b7c1d612b9ceeec1c788165a39eca391e747b9ea8a33b76a91"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.511/podiom_v0.1.511_darwin_amd64.tar.gz"
      sha256 "c2ae3fdb296003facce1f1270601bf5344046a89c8d1893cb05a553a40148001"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.511/podiom_v0.1.511_linux_arm64.tar.gz"
      sha256 "bc9ddff6028fd786ca002265a94c86d9923a0d15f90255845cb50ac2f18a5058"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.511/podiom_v0.1.511_linux_amd64.tar.gz"
      sha256 "4b24c793637c59be0e04868f7f69933ed9b1efed9310b1f3f72ba52791a0d1e5"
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
