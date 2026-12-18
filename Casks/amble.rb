cask "amble" do
  arch arm: "arm64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "bf53680ccf4ce3dbff2d2375f33f2ecaa45c0281c1a21120c470a546ad31be3f",
         intel: "94d198f012927582f2d027e3f167c3479c4a20e42249f9814e9553553843665c"

  url "https://github.com/AmbleCode/amble-releases/releases/download/v#{version}/Amble-#{version}-#{arch}.dmg"
  name "Amble"
  desc "AI coding agents workspace"
  homepage "https://github.com/AmbleCode/amble-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  # The disk image ships the bundle as "Lyre Foundation.app"; install it as Amble.app.
  app "Lyre Foundation.app", target: "Amble.app"

  zap trash: [
    "~/Library/Application Support/Amble Foundation",
    "~/Library/Application Support/Lyre Foundation",
    "~/Library/HTTPStorages/net.lyrestudio.lyre.desktop",
    "~/Library/Logs/Amble Studio",
    "~/Library/Logs/Lyre Studio",
    "~/Library/Preferences/net.lyrestudio.lyre.desktop.plist",
    "~/Library/Saved Application State/net.lyrestudio.lyre.desktop.savedState",
  ]
end
