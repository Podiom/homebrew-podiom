class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.430"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.430/podiom_v0.1.430_darwin_arm64.tar.gz"
      sha256 "73a97e2c957032c4ad57c109bba2de0b0a9fa71b405b16814994e71aac38701f"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.430/podiom_v0.1.430_darwin_amd64.tar.gz"
      sha256 "f8ef90c6176b5d222a8b7645046faa1e357e80230a9f848c7c1d9eb4705bb4de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.430/podiom_v0.1.430_linux_arm64.tar.gz"
      sha256 "1e91b7a1033a0452708f77506d951cee1245fe23edeed039a50ea4bba9015266"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.430/podiom_v0.1.430_linux_amd64.tar.gz"
      sha256 "1343cf7eb82b0bc58118765ee2e3311964e656457d9f20ba4a4f3294493b466d"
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
