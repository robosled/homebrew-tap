cask "robosled-menubar" do
  version "0.4.2"
  sha256 "6ed689f06fcb14f0ec6eaa69a667701efe506c08448cada5fb4a5a9a7c698537"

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
