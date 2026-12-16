cask "retouch" do
  version "1.0.11"
  sha256 "4d7cfdebd476c6b624a5e58f05a7f32c3c255bcafc11b57a6e78fcb8c79ae529"

  url "https://github.com/maesil-9/retouch/releases/download/v#{version}/Retouch-#{version}.dmg"
  name "Retouch"
  desc "Trackpad gestures to control AI agents, plus jitouch-style multitouch gestures"
  homepage "https://github.com/maesil-9/retouch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Retouch.app"

  uninstall launchctl: "local.retouch.core",
            quit:      "local.retouch.Retouch"

  zap trash: [
    "~/Library/Application Support/Retouch",
    "~/Library/Logs/Retouch",
    "~/Library/Preferences/local.retouch.Retouch.plist",
  ]

  caveats <<~EOS
    Open Retouch from the Applications folder after installing or upgrading.
    On first run, allow Accessibility when the guide asks.
  EOS
end
