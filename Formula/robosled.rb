class Robosled < Formula
  desc "Memory-aware queue for the heavy commands coding agents run in parallel"
  homepage "https://github.com/robosled/robosled"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.2/robosled_1.0.2_darwin_arm64.tar.gz"
      sha256 "6e85a078c14921e6d66f15e474f3c3a8e81285e2b27ca7cffb95ef37b5475b2d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robosled/robosled/releases/download/v1.0.2/robosled_1.0.2_linux_amd64.tar.gz"
      sha256 "94d708be84371c367b11545f0a8ba327631acfcdde481e0019244b5e013d23b4"
    end
    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.2/robosled_1.0.2_linux_arm64.tar.gz"
      sha256 "6a9220a32d5c3c6bfec42185be809059dcd6d5edb128ac5463a7597c4f5a1442"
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
