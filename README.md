<div align="center">

# Teagar's Neovim Config

<img src="https://img.shields.io/badge/version-1.1.0-blueviolet?style=for-the-badge&logo=neovim" alt="Version"/>
<img src="https://img.shields.io/github/stars/Teagar/nvim?style=for-the-badge&logo=starship&color=f9c33e" alt="Stars"/>
<img src="https://img.shields.io/github/last-commit/Teagar/nvim/release/1.1.0?style=for-the-badge&logo=git&color=green" alt="Last Commit"/>
<img src="https://img.shields.io/badge/Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white" alt="Lua"/>
<img src="https://img.shields.io/badge/NeoVim-57A143?style=for-the-badge&logo=neovim&logoColor=white" alt="Neovim"/>
<img src="https://img.shields.io/badge/license-MIT-blue?style=for-the-badge" alt="License"/>

<br/>
<br/>

> *A lightning-fast, feature-rich and visually stunning Neovim setup*

</div>

---

## Preview

![home](./assets/home.png)

---

## Features

-  **Blazing fast startup** (~25-30 ms) via [lazy.nvim](https://github.com/folke/lazy.nvim): most plugins load on demand
-  **Native LSP** (`vim.lsp.enable` + `lsp/` configs) for Lua, PHP, Laravel/Blade, TypeScript/JavaScript, HTML, CSS, JSON and C#
-  **C# / MonoGame** development: Roslyn, build errors in the quickfix list, run and debug with [nvim-dap](https://github.com/mfussenegger/nvim-dap) + netcoredbg, HLSL shaders
-  **AI-powered coding** with GitHub Copilot + CodeCompanion
-  **Beautiful UI** powered by Cyberdream theme, Noice, and nvim-notify
-  **Treesitter** (`main` branch) for precise, context-aware syntax highlighting and folding
-  **Fuzzy everything** with Telescope
-  **Clean statusline** with Lualine, showing the active language servers
-  **File explorer** with nvim-tree
-  **Git integration** via Neogit, Gitsigns and Diffview
-  **Auto-pairs, colorizer, icons** and more quality-of-life goodies
-  **vim-be-good** - sharpen your Vim skills without leaving the editor
-  **Discord Rich Presence** via cord.nvim
-  **Laravel support** out of the box

---

## Plugins

| Category | Plugin |
|---|---|
| **Plugin Manager** | [lazy.nvim](https://github.com/folke/lazy.nvim) |
| **Colorscheme** | [cyberdream.nvim](https://github.com/scottmckendry/cyberdream.nvim) |
| **Statusline** | [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) |
| **File Explorer** | [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) |
| **Fuzzy Finder** | [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) |
| **Syntax** | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) |
| **LSP / Installer** | [mason.nvim](https://github.com/mason-org/mason.nvim), [roslyn.nvim](https://github.com/seblyng/roslyn.nvim) |
| **Debugger** | [nvim-dap](https://github.com/mfussenegger/nvim-dap), [nvim-dap-view](https://github.com/igorlfs/nvim-dap-view) |
| **Autocomplete** | [blink.cmp](https://github.com/Saghen/blink.cmp) |
| **AI Coding** | [copilot.vim](https://github.com/github/copilot.vim), [codecompanion.nvim](https://github.com/olimorris/codecompanion.nvim) |
| **Git** | [neogit](https://github.com/NeogitOrg/neogit), [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [diffview.nvim](https://github.com/sindrets/diffview.nvim) |
| **Find & Replace** | [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) |
| **Markdown** | [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) |
| **UI / Notifications** | [noice.nvim](https://github.com/folke/noice.nvim), [nvim-notify](https://github.com/rcarriga/nvim-notify), [nui.nvim](https://github.com/MunifTanjim/nui.nvim) |
| **Keybinding Helper** | [which-key.nvim](https://github.com/folke/which-key.nvim) |
| **Docs Generator** | [neogen](https://github.com/danymat/neogen) |
| **Indentation** | [blink.indent](https://github.com/Saghen/blink.indent) |
| **Transparency** | [transparent.nvim](https://github.com/xiyaowong/transparent.nvim) |
| **Autopairs** | [nvim-autopairs](https://github.com/windwp/nvim-autopairs) |
| **Colorizer** | [nvim-colorizer.lua](https://github.com/norcalli/nvim-colorizer.lua) |
| **Icons** | [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) |
| **Utilities** | [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) |
| **Laravel** | [laravel.nvim](https://github.com/adibhanna/laravel.nvim) |
| **Discord Presence** | [cord.nvim](https://github.com/vyfor/cord.nvim) |
| **Vim Practice** | [vim-be-good](https://github.com/ThePrimeagen/vim-be-good) |

---

## Keymaps

`<leader>` is `Space`. Press `<leader>` and wait to see every group in which-key, or `<leader>?` for the buffer-local keymaps.

| Group | Keys | Action |
|---|---|---|
| **General** | `<leader>e` | Toggle nvim-tree |
| | `<leader>n` | Dismiss Noice messages |
| | `<leader>c` | Toggle colorizer |
| | `<leader>T` | Toggle transparency |
| | `<leader><Enter>` | Open a Kitty terminal |
| **Buffers** | `[b` / `]b` | Previous / next buffer (Neovim default) |
| | `<leader>bn` / `<leader>bp` | Next / previous buffer |
| | `<leader>bd` / `<leader>bD` | Delete the current / all buffers |
| | `<leader>bb` | List buffers (Telescope) |
| **Diagnostics** | `<leader>dl` | Toggle virtual lines |
| | `<leader>dt` | Toggle virtual text |
| **Gitsigns** | `<leader>gl` / `<leader>gn` / `<leader>gs` | Toggle line / number highlight / signs |
| **Telescope** | `<leader>tf` / `<leader>tg` / `<leader>th` | Find files / live grep / help tags |
| **Copilot** | `<leader>ae` / `<leader>ad` / `<leader>as` | Enable / disable / status |
| | `<C-y>` (insert) | Accept suggestion |
| **Debug** | `<F5>` / `<S-F5>` | Start or continue / stop |
| | `<F9>` | Toggle breakpoint |
| | `<F10>` / `<F11>` / `<S-F11>` | Step over / into / out |
| | `<leader>Dc` / `<leader>Db` / `<leader>DB` | Continue / breakpoint / conditional breakpoint |
| | `<leader>Dt` / `<leader>Dv` | Stop / toggle debugger view |
| **.NET** (C# files) | `<leader>mb` | Build (errors go to the quickfix list) |
| | `<leader>mr` | Run in a terminal split |
| | `<leader>mc` | Open the MonoGame content |

Other features are commands that load their plugin on first use: `:Neogit`, `:DiffviewOpen`, `:GrugFar`, `:Neogen`, `:CodeCompanion`, `:Copilot`, `:Artisan`, `:Composer`, `:Laravel*` and `:VimBeGood`.

---

## C# / MonoGame

Open any `.cs` file inside a project and Roslyn starts automatically. Both MonoGame project layouts are supported:

| Layout | Created with | Build, run and debug use | `<leader>mc` opens |
|---|---|---|---|
| Classic | `dotnet new mgdesktopgl` | the `.csproj` above the file | `Content/Content.mgcb` in the MGCB Editor |
| Solution (MonoGame 3.8.6+) | `dotnet new monogame --Platforms gl` | `Platforms/DesktopGL` (or `DesktopVK`) | `Content/Builder/Builder.cs` |

- The first build of a solution-layout project restores the solution automatically, as the template requires.
- `<F5>` builds the project and launches it under netcoredbg, opening the debugger view.
- `.fx` / `.fxh` effect files are detected as HLSL and highlighted by treesitter.

```bash
# MonoGame templates (3.8.6+ creates .NET 10 projects with `dotnet new monogame`)
dotnet new install MonoGame.Templates.CSharp
dotnet new monogame -n MyGame --Platforms gl
```

---

## Structure

```
~/.config/nvim/
├── init.lua                # Entry point: enables vim.loader and loads lua/core
├── lazy-lock.json          # Plugin lockfile
├── lsp/                    # Native LSP server configs (one file per server)
├── after/ftplugin/cs.lua   # C# buffer settings: :compiler dotnet and .NET keymaps
└── lua/
    ├── core/
    │   ├── init.lua        # Loads the config modules in order
    │   └── icons.lua       # Shared icon set
    ├── config/             # Editor configuration (plain Lua modules)
    │   ├── filetypes.lua
    │   ├── settings.lua
    │   ├── lazy.lua        # lazy.nvim bootstrap
    │   ├── mappings.lua
    │   ├── functions.lua
    │   ├── highlights.lua
    │   ├── lsp.lua         # Enables the servers in lsp/
    │   ├── dotnet.lua      # .NET / MonoGame helpers
    │   └── debug.lua       # Optional buffer debugger (disabled by default)
    └── plugins/            # lazy.nvim plugin specs, grouped by area
        └── config/         # Per-plugin options
```

---

## Installation

**Requirements:**
- Neovim >= 0.12
- Git, `tar`, `curl`, a C compiler and [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) >= 0.26.1 (for treesitter parsers)
- A [Nerd Font](https://www.nerdfonts.com/) v3 (for icons)
- Node.js (for Copilot and some language servers)
- `ripgrep` (for Telescope live grep)
- .NET SDK 10 (only for C# / MonoGame)

```bash
# Backup your existing config (if any)
mv ~/.config/nvim ~/.config/nvim.bak

# Clone the repository
git clone -b release/1.1.0 https://github.com/Teagar/nvim.git ~/.config/nvim

# Launch Neovim - lazy.nvim installs the plugins and treesitter installs the parsers
nvim
```

Then install the language servers and the debugger with Mason:

```vim
:MasonInstall lua-language-server intelephense laravel-ls typescript-language-server html-lsp css-lsp json-lsp roslyn netcoredbg
```

`roslyn` comes from the [Crashdummyy registry](https://github.com/Crashdummyy/mason-registry), which is already configured in `lua/plugins/config/mason.lua`.

---

## Configuration

| Path | Purpose |
|---|---|
| `lua/config/settings.lua` | Neovim options (tab width, line numbers, clipboard, folds...) |
| `lua/config/mappings.lua` | Custom keybindings |
| `lua/config/functions.lua` | Autocommands (relative numbers, cursorline) |
| `lua/config/highlights.lua` | Colorscheme and diagnostic signs |
| `lua/config/lsp.lua` | Which language servers are enabled |
| `lsp/<server>.lua` | Per-server settings (command, filetypes, root markers) |
| `lua/plugins/*.lua` | Plugin specs and lazy-loading triggers |
| `lua/plugins/config/*.lua` | Per-plugin options |

To add a language server, create `lsp/<name>.lua` and add `vim.lsp.enable("<name>")` to `lua/config/lsp.lua`.

---

## Contributing

Pull requests are welcome! For major changes, please open an issue first to discuss what you'd like to change.

---

## License

Distributed under the MIT License. See [LICENSE](./LICENSE) for more information.

---

<div align="center">

Made with love and lots of `:wq`|`:x` by [Teagar](https://github.com/Teagar)

</div>
