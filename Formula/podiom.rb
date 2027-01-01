class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.594"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.594/podiom_v0.1.594_darwin_arm64.tar.gz"
      sha256 "1ba5671f652a6f073a7995e9b1b1fc40228000f5bd35cc5d4dd80a3f8832e3ce"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.594/podiom_v0.1.594_darwin_amd64.tar.gz"
      sha256 "ed4133e0917a7c5c867bacb991b46cc3adad1099c2902129233325f0d2d1c139"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.594/podiom_v0.1.594_linux_arm64.tar.gz"
      sha256 "0a053de21451a1d21710cdcdcfbc16444acf2bac1b6e1ca6f7b8a6e33db982f5"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.594/podiom_v0.1.594_linux_amd64.tar.gz"
      sha256 "c7863d1b73d6806fd1c205011465775dc9a97155120575c8dd535651c17a43b4"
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
