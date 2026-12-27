cask "removemacai" do
  version "1.5.1"
  sha256 "da6bf5e7e28bdaed800d4afabf84d02228b621984299059bb26d44c6af0f2873"

  url "https://ghfast.top/https://github.com/omlahore/RemoveMacAI/releases/download/v#{version}/RemoveMacAI.zip"
  name "RemoveMacAI"
  desc "Turns off Apple Intelligence and removes its models"
  homepage "https://github.com/omlahore/RemoveMacAI"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "RemoveMacAI.app"
  binary "#{appdir}/RemoveMacAI.app/Contents/MacOS/RemoveMacAI", target: "removemacai"

  uninstall quit: "io.github.omlahore.removemacai.app"

  zap launchctl: [
        "io.github.omlahore.removemacai.clean",
        "io.github.omlahore.removemacai.updates",
        "io.github.omlahore.removemacai.watch",
      ],
      trash:     [
        "~/Library/Application Support/RemoveMacAI",
        "~/Library/Preferences/io.github.omlahore.removemacai.app.plist",
      ]
end