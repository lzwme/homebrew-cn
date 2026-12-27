cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.10"
  sha256 arm:   "4f63d41d46bb3817e45fdbb43fe197e809f09d162069351a6304fd91b078e953",
         intel: "49a4dd9478400ba69f7e2a0784b0dfa1bf584571fb6d9d9bbce736157607b4f9"

  url "https://ghfast.top/https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end