class Podiom < Formula
  desc "Thin orchestration layer for local LLM agents"
  homepage "https://github.com/Podiom/Podiom"
  version "0.1.501"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.501/podiom_v0.1.501_darwin_arm64.tar.gz"
      sha256 "5abefc302db39062c828a83d01192201c49994df1fea439a03e331f46128b624"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.501/podiom_v0.1.501_darwin_amd64.tar.gz"
      sha256 "85be19c846e0ab8fb5bcd51e1560b0e73730ba7436c486ee3af096520fb94f48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.501/podiom_v0.1.501_linux_arm64.tar.gz"
      sha256 "1e1db5c1752e61a5bbb99f134283bfaf38c02fb23b153bc3029109ff95e0c2e8"
    end

    on_intel do
      url "https://github.com/Podiom/Podiom/releases/download/v0.1.501/podiom_v0.1.501_linux_amd64.tar.gz"
      sha256 "80a40b7bce14ac94a8cc5eedc209df71dce91ff5ea029d6e70ca1b4f90ee1079"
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
