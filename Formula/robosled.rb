class Robosled < Formula
  desc "Memory-aware queue for the heavy commands coding agents run in parallel"
  homepage "https://github.com/robosled/robosled"
  license "MIT"

  # The release's prebuilt archives; their sha256 values are those of the release's checksums.txt.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.1/robosled_1.0.1_darwin_arm64.tar.gz"
      sha256 "8eff434ed8b57bc03a5bc0d4b4d070299c543b6e8335ac4c05818c685faaef92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robosled/robosled/releases/download/v1.0.1/robosled_1.0.1_linux_amd64.tar.gz"
      sha256 "9f673672882a29186156befe96c1c4e4e8700808b3a9a663b28a9ed72a812ef1"
    end
    on_arm do
      url "https://github.com/robosled/robosled/releases/download/v1.0.1/robosled_1.0.1_linux_arm64.tar.gz"
      sha256 "d9a05c32a327773250cf8503318bc8d75f7f1342ee107b26debc4bfc07f2fe89"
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
