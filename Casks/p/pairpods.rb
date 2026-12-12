cask "pairpods" do
  version "0.8.0"
  sha256 "96e7f85fab45e0923df5e6b06e96a6d04ee312a4487bcf0c4388a2c75790b1aa"

  url "https://ghfast.top/https://github.com/wozniakpawel/PairPods/releases/download/v#{version}/PairPods-#{version}.app.zip"
  name "PairPods"
  desc "Share audio between two Bluetooth devices"
  homepage "https://pairpods.app/"

  auto_updates true
  depends_on macos: :ventura

  app "PairPods.app"

  zap trash: [
    "~/Library/Application Scripts/com.wozniakpawel.PairPods",
    "~/Library/Containers/com.wozniakpawel.PairPods",
  ]
end