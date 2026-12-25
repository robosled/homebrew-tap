cask "robosled-menubar" do
  version "0.5.0"
  sha256 "35b44ef11c9bb7f921d76975eaf89a4e7ead9f4ca11fa9391f0bdc4da2b5dbb6"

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
