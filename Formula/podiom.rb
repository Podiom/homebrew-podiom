class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.432"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.432/podiom_v0.1.432_darwin_arm64.tar.gz"
      sha256 "9da754b34efde341c776328ceaf884d4d4f99d73a837f84914e142b7a534a157"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.432/podiom_v0.1.432_darwin_amd64.tar.gz"
      sha256 "f9a57f5c543180815a67ba8b61c8141c6916a514e5e111b3d4c0eb2fad9734a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.432/podiom_v0.1.432_linux_arm64.tar.gz"
      sha256 "86e35d4ef283f6dbcc2da3ec3c61e14c8ca23861e611aca2d58242f2a9c84789"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.432/podiom_v0.1.432_linux_amd64.tar.gz"
      sha256 "0a5a28e3366725b925412fb622f88037dd7515354425048d1f5a03d2d901f811"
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
