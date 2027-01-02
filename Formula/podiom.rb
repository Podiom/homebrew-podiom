class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.606"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.606/podiom_v0.1.606_darwin_arm64.tar.gz"
      sha256 "5fbb674f9a061ef50b63b70beb263bf5477eae1abc444c02a4f830272cca2052"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.606/podiom_v0.1.606_darwin_amd64.tar.gz"
      sha256 "4f34084ad3218e2b8c3d0db7899d1ad7419fbe2e496ff871e3fae391bbe81282"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.606/podiom_v0.1.606_linux_arm64.tar.gz"
      sha256 "b516fe38ee25bde504dd6f858c6cf46e00420f46bd687a8b03716266548e5e84"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.606/podiom_v0.1.606_linux_amd64.tar.gz"
      sha256 "93a0f2c691f0c763200a4033b29300b2621ea6451c0cba5de5797838640eae3e"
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
