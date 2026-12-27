cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.14.1"
  sha256 arm:   "8aef3c1b804ee9cd61defa72f8ba35c9770dbefcc62ce0ff4c639bbdb111341d",
         intel: "1277cbe90d6da2f36b17b501030c2246706f170bb7d698192ac3b050ee68dcd4"

  url "https://downloads.capy.ai/stable/Capy-#{version}-#{arch}.dmg"
  name "Capy"
  desc "Desktop app for coding agents"
  homepage "https://capy.ai/"

  livecheck do
    url "https://downloads.capy.ai/stable/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Capy.app"

  uninstall quit: "ai.capy.desktop"

  zap trash: [
    "~/Library/Application Support/Capy",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.capy.desktop.sfl*",
    "~/Library/Preferences/ai.capy.desktop.plist",
  ]
end