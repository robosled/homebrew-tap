class Robosled < Formula
  desc "Memory-aware queue for the heavy commands coding agents run in parallel"
  homepage "https://robosled.dev"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.1.0/robosled_1.1.0_darwin_arm64.tar.gz"
      sha256 "38e6b76e9460d7f776c40b69b2c60f16ee614303130cc1ca5f442e0fbdae71e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robosled/robosled/releases/download/v1.1.0/robosled_1.1.0_linux_amd64.tar.gz"
      sha256 "65b75643c146ceb7fe4957ef22099eda6aa467e928c33d678ad0fc3e719b4813"
    end
    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.1.0/robosled_1.1.0_linux_arm64.tar.gz"
      sha256 "6967ec675c542fcec6d92dce760afdb8d84feca103a455f982370abe8e53a677"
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
