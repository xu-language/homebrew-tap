cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "bd11316310afa2afeb6ea107e9bd4811cfc38ed7da7300ba74b293aef2b52d61",
         intel: "eed0a3ca541d9c830a48c9edfb614bfef8bbca2108aee01e5ab63bb7d7771b7b"

  url "https://github.com/xu-language/prompt/releases/download/v#{version}/Prompt-#{version}-macos-#{arch}.dmg"
  name "Prompt"
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"

  app "Prompt.app"
  binary "#{appdir}/Prompt.app/Contents/MacOS/prompt"
  binary "#{appdir}/Prompt.app/Contents/MacOS/xush"

  zap trash: [
    "~/Library/Application Support/Prompt",
  ]
end
