class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.513"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.513/podiom_v0.1.513_darwin_arm64.tar.gz"
      sha256 "5787080636a713f0360bf4e2c729a9e9815a1ce366e386311b33c932bef1b284"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.513/podiom_v0.1.513_darwin_amd64.tar.gz"
      sha256 "9d817041b5003dfa97e4dcfd254a410f33a9c3b2b142d82f0f5cc5d7272d6671"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.513/podiom_v0.1.513_linux_arm64.tar.gz"
      sha256 "a9643e9d51325edf66e85ae8e0d30c215297d868c2bef03deb2942054259d8b7"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.513/podiom_v0.1.513_linux_amd64.tar.gz"
      sha256 "b9d6088162ec080a367744932d9e9f4d3ab3f426bfee85ebe8b64eac3231c9ac"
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
