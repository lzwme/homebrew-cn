cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.6"
  sha256 arm:   "c9ca951b5fb2e53801b0d60b3cb96b5bcf0906229e1f33827052e9fc3d941194",
         intel: "8b223fc83615826e62b41fd22a95851c479fe5fcb854eccead485720ea61c8ab"

  url "https://strawberrybucket.com/strawberry-#{version}-#{arch}.dmg"
  name "Strawberry"
  desc "AI-powered web browser"
  homepage "https://strawberrybrowser.com/"

  livecheck do
    url "https://strawberrybucket.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Strawberry.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.mirror-browser.sfl*",
    "~/Library/Application Support/strawberry",
    "~/Library/Preferences/com.mirror-browser.plist",
  ]
end