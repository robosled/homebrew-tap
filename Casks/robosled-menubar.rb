cask "robosled-menubar" do
  version "0.4.0"
  sha256 "83501af778961e5ce5a7931eb697516d2d3f2dd7c084f2f27021f868721bc71a"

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
