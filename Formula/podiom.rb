class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.424"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.424/podiom_v0.1.424_darwin_arm64.tar.gz"
      sha256 "48ea8838f807021a2596bd1783239aacca14fc8c3bd657c94e04acd9107cbe30"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.424/podiom_v0.1.424_darwin_amd64.tar.gz"
      sha256 "283bdf3e68acb3211638500c07dbb094a178f6b6d419cf9a2d88771d1f3e1308"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.424/podiom_v0.1.424_linux_arm64.tar.gz"
      sha256 "df64886f674bfa738ad61fd5541def63ad34abba95b1ff80af3784acd6da52cf"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.424/podiom_v0.1.424_linux_amd64.tar.gz"
      sha256 "c029f318e370816e7f4c8eb3ca9dd99669184f94803fa1e49171cd9b58781bcc"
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
