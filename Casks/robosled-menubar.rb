cask "robosled-menubar" do
  version "0.4.1"
  sha256 "39fa0d292afb6bb06a03d08a8bb7d80edf86566091d34b5ff686a2642bf36c83"

  url "https://github.com/robosled/robosled-menubar/releases/download/v#{version}/robosled-menubar-#{version}.zip"
  name "Robosled"
  desc "Menu bar view of what robosled runs, queues and holds in memory"
  homepage "https://github.com/robosled/robosled-menubar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Robosled.app"

  uninstall quit: "io.github.robosled.menubar"

  zap trash: [
    "~/Library/Preferences/io.github.robosled.menubar.plist",
    "~/Library/Saved Application State/io.github.robosled.menubar.savedState",
  ]
end
