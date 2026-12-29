# homebrew-tap

Official Homebrew tap for [`xu-language`](https://github.com/xu-language) desktop apps (`prompt`, `forge`) and CLI tools (`xu`, `xum`, `prompt`, `fatext`).

## Desktop Apps (Casks — Recommended on macOS)

Install native macOS `.app` bundles into `/Applications` so you can launch directly from Launchpad, Spotlight, Finder, or Dock (optional CLI wrappers are linked automatically into `PATH`):

### `prompt` — 令台 Prompt Desktop Terminal Emulator (`Prompt.app`)

```sh
brew install --cask xu-language/tap/prompt
```

- **App**: `/Applications/Prompt.app` (also links `prompt` and `xush` CLI commands)
- **Website**: [`prompt.xulang.org`](https://prompt.xulang.org)
- **Source**: [`xu-language/prompt`](https://github.com/xu-language/prompt)
- **Verification**: Verified against release `SHA256SUMS.txt` at [`xu-language/prompt/releases`](https://github.com/xu-language/prompt/releases)

### `forge` — 天工 Forge Desktop Code & Text Editor (`Forge.app`)

```sh
brew install --cask xu-language/tap/forge
```

- **App**: `/Applications/Forge.app` (also links `forge` CLI command)
- **Website**: [`forge.xulang.org`](https://forge.xulang.org)
- **Source**: [`xu-language/forge`](https://github.com/xu-language/forge)
- **Verification**: Verified against release `SHA256SUMS.txt` at [`xu-language/forge/releases`](https://github.com/xu-language/forge/releases)

## Formulas (CLI Tools)

### `xu` — Xu Programming Language Toolchain & Command Suite

```sh
brew install xu-language/tap/xu
xu --version
xu version --all
```

- **Commands included**: `xu`, `xu-fmt`, `xu-doc`, `xu-map`, `xu-doctor`, `xu-lsp`, `xu-desktop`, `xu-phone`, `xu-native`, `xu-setup`, `xu-update`, `xu-xacp` (with bundled stdlib `src/`, `packages/`, and `xu_native.h`)
- **Upgrade**: `brew upgrade xu-language/tap/xu` (recommended over `xu update` for Homebrew-managed installs)
- **Source**: [`xu-language/xu`](https://github.com/xu-language/xu)
- **Platforms**: macOS (`arm64` / `x64`), Linux (`arm64` / `x64`)
- **Verification**: Verified against release `SHA256SUMS` at [`xu-language/xu/releases`](https://github.com/xu-language/xu/releases)

### `xum` — GPU-First Multi-Core Media & AI Engine

```sh
brew install xu-language/tap/xum
xum --version
xum doctor
```

- **Source**: [`xu-language/xum`](https://github.com/xu-language/xum)
- **Platforms**: macOS (`arm64` / `x64`), Linux (`arm64` / `x64`)
- **Verification**: Verified against release `SHA256SUMS` at [`xu-language/xum/releases`](https://github.com/xu-language/xum/releases)

### `prompt` (CLI-only formula for Linux / headless)

```sh
brew install xu-language/tap/prompt
prompt --version
prompt --smoke
xush --version
```

- **Commands included**: `prompt`, `xush` (with bundled `assets/` fonts/icons and default `config.xun`)
- **License**: MIT License
- **Website**: [`prompt.xulang.org`](https://prompt.xulang.org)
- **Source**: [`xu-language/prompt`](https://github.com/xu-language/prompt)
- **Platforms**: macOS (`arm64` / `x64`), Linux (`arm64` / `x64`)

### `fatext` — Single-Binary CLI Client for `fatext.com`

```sh
brew install xu-language/tap/fatext
fatext --version
```

- **Source**: [`xu-language/fatext-cli`](https://github.com/xu-language/fatext-cli)
- **Verification**: Verified against release `SHA256SUMS` at [`https://fatext.com/dl/SHA256SUMS`](https://fatext.com/dl/SHA256SUMS)
