class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.604"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.604/podiom_v0.1.604_darwin_arm64.tar.gz"
      sha256 "b23adc38079ac00e7daae82b13d9db8c7ad95bfcdfb74e54d2a83e6ed377766d"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.604/podiom_v0.1.604_darwin_amd64.tar.gz"
      sha256 "78cf20d68a6cf662f6c0686a001d2ebc8e6026f3bace9c631b6b2ef8ded103e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.604/podiom_v0.1.604_linux_arm64.tar.gz"
      sha256 "7dcdc54706b1c8b86e7517ace38670ad17b1ae9e19134220cd5df619c8d12997"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.604/podiom_v0.1.604_linux_amd64.tar.gz"
      sha256 "df3f6daf4ee2208fd5c043b6f65f41ea2b94239aa789aedb7042d163bbe9a1a5"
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
