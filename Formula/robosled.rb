class Robosled < Formula
  desc "Memory-aware queue for the heavy commands coding agents run in parallel"
  homepage "https://robosled.dev"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.2.0/robosled_1.2.0_darwin_arm64.tar.gz"
      sha256 "6f18d6ab482193c215d5743e503c49e134ffe599b9d25ab7b76d3fd942978e75"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robosled/robosled/releases/download/v1.2.0/robosled_1.2.0_linux_amd64.tar.gz"
      sha256 "caa89c2ec123c64a3bf3a6714214c397770fc3e69b44510da5bed2a8b81323b6"
    end
    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.2.0/robosled_1.2.0_linux_arm64.tar.gz"
      sha256 "dd7bfce9805f6f6b834a1e03e47637e47c244885ac504f0ed16118bd5b1d37d2"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "robosled"
    bash_completion.install "completions/robosled.bash" => "robosled"
    zsh_completion.install "completions/_robosled"
    fish_completion.install "completions/robosled.fish"
  end

  test do
    assert_match "robosled #{version}", shell_output("#{bin}/robosled version")
  end
end
