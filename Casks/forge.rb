cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "7edac3b81605cc2a3ba3adc3f7818b31c86b0821c702743741f476e38f689615",
         intel: "46da919d4c26586b14d6a8a7729823745733f79b80c6bc530a30f345d21ae676"

  url "https://github.com/xu-language/forge/releases/download/v#{version}/forge-#{version}-macos-#{arch}-app.tar.gz"
  name "Forge"
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"

  app "Forge.app"
  binary "#{appdir}/Forge.app/Contents/MacOS/forge"

  zap trash: [
    "~/Library/Application Support/Forge",
  ]
end
