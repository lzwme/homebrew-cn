cask "t3-code-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.1.16"
  sha256 arm:          "a9cb55a39c98e7d135e966edccc222a08c7ddba23c950e6730a3e045efd714b1",
         arm64_linux:  "44663d582c950774ef9fb1507349d96102dd3e71f5b728a88e20acf67b447c04",
         x86_64_linux: "f1ba7ef3a640126cfdffd328e2ddbc3d634aa251189889f10b2242a481d413ca"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://ghfast.top/https://github.com/pingdotgg/t3code/releases/download/v#{version}/t3-#{version}-#{os}-#{arch}.tar.gz"
  name "T3 Code CLI"
  desc "Server and command-line interface for T3 Code"
  homepage "https://t3.codes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "t3-#{version}-#{os}-#{arch}/t3"
  generate_completions_from_executable "t3-#{version}-#{os}-#{arch}/t3", "--completions"

  zap rmdir: "~/.t3"
end