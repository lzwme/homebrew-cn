cask "dawn" do
  arch arm: "aarch64", intel: "amd64"

  version "0.2.0.579"
  sha256 arm:   "ac77fd4e91ae9d61534c07d7aeee0564832a2e609637304abc19296d1dce0825",
         intel: "92d85d5f613719c679b93c3680ebb8f88f152ad9ca1c9e667ed7e60a1110bdca"

  url "https://cdn.dawn.gg/launcher/builds/#{version}/site/dawn-launcher-#{version}-mac-#{arch}.dmg"
  name "Dawn"
  desc "Minecraft launcher and client"
  homepage "https://dawn.gg/"

  livecheck do
    url "https://cdn.dawn.gg/launcher/site/manifest.json"
    strategy :json do |json|
      next unless json["installers"]&.any? { |installer| installer["platform"] == "mac-#{arch}" }

      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Dawn (Feather).app"

  uninstall launchctl: "gg.dawn.launcher.login",
            quit:      "gg.dawn.launcher",
            pkgutil:   "gg.dawn.launcher.pkg"

  zap trash: [
        "/Applications/.dawn-update.lock",
        "~/Library/LaunchAgents/gg.dawn.launcher.login.plist",
        "~/Library/Preferences/gg.dawn.launcher.plist",
        "~/Library/Saved Application State/gg.dawn.launcher.savedState",
      ],
      rmdir: "~/.dawn"
end