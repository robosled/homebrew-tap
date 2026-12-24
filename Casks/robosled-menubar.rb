cask "robosled-menubar" do
  version "0.4.3"
  sha256 "c65be7f9b956f1fa39c10d0bee01e47d8fe54d967ffca733b94d2737c441cf24"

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
