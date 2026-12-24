class Robosled < Formula
  desc "Memory-aware queue for the heavy commands coding agents run in parallel"
  homepage "https://robosled.dev"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.4/robosled_1.0.4_darwin_arm64.tar.gz"
      sha256 "6c8d1e7c30424c90f0b598d19054b08c9f4156eddf24e258aab119837f1d9f09"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robosled/robosled/releases/download/v1.0.4/robosled_1.0.4_linux_amd64.tar.gz"
      sha256 "ce828d8d3a0ad23a62ce0e2080f713a1d11ec988b0273387b9f1f9c20c1b133c"
    end
    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.4/robosled_1.0.4_linux_arm64.tar.gz"
      sha256 "5e083d0bc58efa3908a80a3512daccf6bf7a2d8af1e58101f68b36dc7c6ec600"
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
