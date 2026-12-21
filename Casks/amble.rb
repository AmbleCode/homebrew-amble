cask "amble" do
  arch arm: "arm64", intel: "x64"

  version "0.2.7"
  sha256 arm:   "ed307a92d0913130827fb816cd4f3256c46076aac25c78c67452372cf7a63501",
         intel: "99dc0d5e938d5bd5348c7d22c3fda1c81b548a7145148992a632f028c888ab86"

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
