class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.426"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.426/podiom_v0.1.426_darwin_arm64.tar.gz"
      sha256 "6096f393ebb3e21f867742a97ddb997af471218a1c0d8fab8c2e90d8426e881a"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.426/podiom_v0.1.426_darwin_amd64.tar.gz"
      sha256 "477d638546859a4ffc284bfa031f2358344411780156a8cbdce44278bd0db420"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.426/podiom_v0.1.426_linux_arm64.tar.gz"
      sha256 "46ae4b1584ead9783935270b3fc3635e72c9665c7f2e65298e992ea0534ff233"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.426/podiom_v0.1.426_linux_amd64.tar.gz"
      sha256 "e17bb881c822122fd6b8104fdd86e272ec6802f8bcf6f5d990e48744fcfcc346"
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
