cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "d7fc9ca9d50f0bb31e944f472f43d6be2ee155b40e47c9b03cb979571c8222d7",
         intel: "0601097e7a4a3446fbd6337ed9cb13c52c47ef6411329d771faa66bf34e41ca6"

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
