cask "amble" do
  arch arm: "arm64", intel: "x64"

  version "0.2.8"
  sha256 arm:   "287ad837b8e64d46c526e91801f8336352e79470164c4685106e019a62e937c9",
         intel: "d3b72eb4d47fd09979067354cd8e4baf0245f580340b717d6e38d60523f3cd3e"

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
