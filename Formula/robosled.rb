class Robosled < Formula
  desc "Memory-aware queue for the heavy commands coding agents run in parallel"
  homepage "https://robosled.dev"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.3/robosled_1.0.3_darwin_arm64.tar.gz"
      sha256 "c6fc18d3f86bc9f570eba8cd86610aa9ca714f66dbf5cf46908667893f111ae5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robosled/robosled/releases/download/v1.0.3/robosled_1.0.3_linux_amd64.tar.gz"
      sha256 "7730131b61bb62f3c0082e6e9268250889ac88feab96d0dec77640cb6eb45007"
    end
    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.3/robosled_1.0.3_linux_arm64.tar.gz"
      sha256 "10eb660ba8e843c49c79191d7f41368f38ccd2a5f19fd047b3d1dd6943d7b151"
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
