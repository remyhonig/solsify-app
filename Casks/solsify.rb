cask "solsify" do
  version "0.1.1"
  sha256 "974477f2dc02a1de514ad8c27b55010a6dc56a7dd72b3a58ac62f6a6e9984a59"

  url "https://github.com/remyhonig/solsify-app/releases/download/v#{version}/Solsify-macos-arm64.zip"
  name "Solsify"
  desc "Desktop music library and Soulseek client"
  homepage "https://github.com/remyhonig/solsify-app"

  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "Solsify.app"
end
