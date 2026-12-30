cask "amble" do
  arch arm: "arm64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "e6fee073ed4d68fc0e4365faddc4368706b087c70d64ee8fcd9298374d408eaf",
         intel: "fed248c72988e956891d4b4dad93f91810f3a2a2e76b0bf5f01a42e31cc515ad"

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

  # The disk image ships Amble.app.
  app "Amble.app"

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
