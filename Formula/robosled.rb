class Robosled < Formula
  desc "Memory-aware queue for the heavy commands coding agents run in parallel"
  homepage "https://github.com/robosled/robosled"
  version "1.0.0"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.0/robosled_1.0.0_darwin_arm64.tar.gz"
      sha256 "6f4bbc795da1a8a2e070516da83e0cde2ad79f463fa8180e64d9f4903e59a638"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robosled/robosled/releases/download/v1.0.0/robosled_1.0.0_linux_amd64.tar.gz"
      sha256 "e455b47f98bc41e0a8b3d79a0767f42fad29a5d8c2bf4895aa02735f3c57f9c1"
    end
    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.0/robosled_1.0.0_linux_arm64.tar.gz"
      sha256 "ecac02c051497a7a78bda64e0ded39a6c0e0349d9c25dae2dbe4037fbd127ab0"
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
