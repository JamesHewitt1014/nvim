**Install**

1. Install neovim (version v0.11+)
2. `git clone https://github.com/JamesHewitt1014/nvim.git ~/.config/nvim`

**Dependencies**

* `git` — required for installing `mini.nvim`/plugins and as the default picker backend
* `ripgrep` (`rg`) — optional (improves search; defaults to `git` without it)
* `fd` — optional (improves fuzzy file searching; defaults to `git` without it)
* `tree-sitter-cli` — required by Treesitter to install parsers
* `npm`, `cargo`, or `pip` — may be required by Mason to install various language tools
* Nerd Font — recommended for icons (bundled fonts are available in `fonts/`)
* AI CLIs (`claude`, `agy`, `codex`, `muse`) — optional, used by `sidekick.nvim`

**Plugins**

Managed with `mini.deps` (auto-bootstrapped on first launch):

* **UI & Navigation**: `mini.nvim` (`mini.files`, `mini.pick`, `mini.extra`, `mini.icons`, `mini.jump`, `mini.pairs`, etc.), `lualine.nvim`, `harpoon` (v2), `themery.nvim`
* **Language Tools**: `mason.nvim`, `mason-lspconfig.nvim`, `nvim-lspconfig`, `lazydev.nvim`, `blink.cmp`, `nvim-treesitter` (`main`)
* **AI**: `sidekick.nvim`

**Keymaps** (Leader: `Space`)

| Key | Action |
| --- | --- |
| `Tab` | Toggle file explorer |
| `<leader>` | Main actions (search, open files, help, bookmarks, etc) |
| `<C-h/j/k/l>` | Move between windows |
| `K` | Hover documentation |
| `gd` / `gD` / `gr` / `gI` / `gT` | Definition / declaration / references / implementation / type definition |
| `<C-w` | Window management |

