# nvim-config

Personal Neovim configuration built around **lazy.nvim** and the native LSP client (`vim.lsp.config`) of **Neovim 0.12**. Optimized for Go, JavaScript/TypeScript, and web development.

## Features

- **Plugin manager:** [lazy.nvim](https://github.com/folke/lazy.nvim) with lazy-loading and committed `lazy-lock.json`
- **LSP:** Native `vim.lsp.config` + `mason.nvim` + `mason-lspconfig` + `SchemaStore.nvim` (servers auto-installed and configured)
- **Completion:** `nvim-cmp` + `LuaSnip` + `friendly-snippets`
- **Formatting:** `conform.nvim` (format on save via `stylua`, `prettier`, `goimports`, `gofmt`, `black`, `isort`, `djlint`)
- **Linting:** `nvim-lint` (`eslint_d`, `golangci-lint`, `tidy`, `djlint`, `ruff` via LSP)
- **Fuzzy finder:** Telescope (with `telescope-fzf-native`)
- **Syntax:** `nvim-treesitter` (`main` branch)
- **File explorer:** Neo-tree (with file watcher and clipboard yank mappings)
- **Git integration:** `gitsigns.nvim` (hunk navigation, preview, staging, blame)
- **REST client:** `kulala.nvim` for HTTP/REST request execution and inspecting responses
- **Terminal:** `toggleterm.nvim` with custom winbar tab navigation (active outside tmux)
- **Multiplexer:** `vim-tmux-navigator` for seamless navigation between Neovim splits and tmux panes
- **UI:** `lualine.nvim`, `alpha-nvim` (dashboard), `indent-blankline.nvim`, `todo-comments.nvim`, `which-key.nvim`
- **Themes:** Switchable at runtime with `themery.nvim` (`<leader>ut`):
  - **Catppuccin:** Mocha, Macchiato, Frappe, Latte
  - **Tokyo Night:** Night, Storm, Moon, Day
  - **Rosé Pine:** Main, Moon, Dawn
  - **Gruvbox:** Hard, Medium, Soft, Light
- **Editing:** `nvim-autopairs`, `nvim-ts-autotag`, `nvim-surround`

## Structure

```
.
├── init.lua
├── lazy-lock.json
└── lua
    ├── config
    │   ├── autocmds.lua     # autocommands (kulala folding, highlights, etc.)
    │   ├── filetypes.lua    # custom filetype detection (htmldjango)
    │   ├── keymaps.lua      # general keymaps & window navigation
    │   ├── lazy.lua         # lazy.nvim bootstrap & setup
    │   └── options.lua      # editor options
    └── plugins
        ├── alpha.lua
        ├── autopairs.lua
        ├── colorscheme.lua
        ├── completion.lua
        ├── editor.lua       # indent-blankline, todo-comments, surround, autotag
        ├── formatting.lua   # conform.nvim
        ├── gitsigns.lua
        ├── kulala.lua       # REST client
        ├── linting.lua      # nvim-lint
        ├── lsp-config.lua   # native LSP & mason-lspconfig & SchemaStore
        ├── lualine.lua
        ├── neo-tree.lua
        ├── telescope.lua
        ├── themery.lua      # theme switcher
        ├── tmux-navigator.lua
        ├── toggleterm.lua   # terminal manager
        ├── tools.lua        # mason-tool-installer
        ├── treesitter.lua
        └── which-key.lua
```

Tree-sitter queries are extended in `after/queries/python/highlights.scm`.

## Requirements

- Neovim **0.12+**
- `git`, `make`, a C compiler (`gcc` or `clang`)
- [`ripgrep`](https://github.com/BurntSushi/ripgrep) (Telescope live grep)
- [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter) (building Treesitter parsers)
- `node` and `npm` (Prettier, ESLint, TypeScript tooling)
- `go` (Go tooling)
- A [Nerd Font](https://www.nerdfonts.com/) set in your terminal

On Arch Linux:

```sh
sudo pacman -S neovim git base-devel ripgrep tree-sitter-cli nodejs npm go
```

## Installation

Back up any existing config first:

```sh
mv ~/.config/nvim ~/.config/nvim.bak
```

Clone the repository and launch Neovim; plugins install automatically on first launch:

```sh
git clone https://github.com/MuhammedMahmoud0/nvim-config ~/.config/nvim
nvim
```

Then run `:Mason` to verify installed language servers and formatters, or `:checkhealth` if troubleshooting.

## Key Mappings

- **Leader key:** `<Space>`
- **Local leader:** `\`
- **Modes:** `n` = normal, `i` = insert, `v` = visual/select, `t` = terminal, `s` = snippet

### Saving & Clipboard

| Key | Mode | Action |
|---|---|---|
| `<C-s>` | `n`, `i` | Save all buffers (`:wall`) |
| `<leader>y` | `n`, `v` | Yank selection to system clipboard |
| `<leader>Y` | `n`, `v` | Yank line to system clipboard |
| `<leader>d` | `n`, `v` | Delete selection to system clipboard |
| `<leader>D` | `n`, `v` | Delete to end of line into system clipboard |
| `<leader>p` | `n` | Paste after cursor from system clipboard |
| `<leader>P` | `n` | Paste before cursor from system clipboard |

### Editing (Line Movement & Duplication)

| Key | Mode | Action |
|---|---|---|
| `<A-S-j>` | `n` | Move line down |
| `<A-S-k>` | `n` | Move line up |
| `<A-S-j>` | `v` | Move selection down |
| `<A-S-k>` | `v` | Move selection up |
| `<C-d>` | `n` | Duplicate line |
| `<C-d>` | `v` | Duplicate selection |

### Windows & Tmux Navigation

Outside tmux (`TMUX` unset):

| Key | Mode | Action |
|---|---|---|
| `<C-h>` | `n` | Previous window (wraps around) |
| `<C-l>` | `n` | Next window (wraps around) |
| `<C-j>` | `n` | Lower window |
| `<C-k>` | `n` | Upper window |

Inside tmux, `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` are mapped by `vim-tmux-navigator` to move seamlessly between Neovim splits and tmux panes (left / down / up / right).

### File Explorer (Neo-tree)

| Key | Mode | Action |
|---|---|---|
| `<leader>e` | `n` | Toggle Neo-tree |
| `<leader>o` | `n` | Focus Neo-tree |
| `Y` | inside Neo-tree | Copy file/directory path to clipboard |
| `Z` | inside Neo-tree | Expand all nodes |

Press `?` inside Neo-tree to see its built-in mappings (create, rename, delete, etc.).

### Fuzzy Finder (Telescope)

| Key | Mode | Action |
|---|---|---|
| `<leader>ff` | `n` | Find files |
| `<leader>fg` | `n` | Live grep |
| `<leader>fb` | `n` | Buffers |
| `<leader>fh` | `n` | Help tags |
| `<leader>fd` | `n` | Workspace diagnostics |
| `<leader>ft` | `n` | Find TODO comments (`todo-comments.nvim`) |

### LSP & Code

*(Buffer-local mappings attached when an LSP server attaches)*

| Key | Mode | Action |
|---|---|---|
| `gd` | `n` | Go to definition |
| `K` | `n` | Hover information (Neovim default LSP hover) |
| `<leader>ca` | `n`, `v` | Code actions |
| `<leader>gr` | `n` | References |
| `<leader>cr` | `n` | Rename symbol |
| `<leader>cd` | `n` | Show diagnostic float |
| `<leader>gf` | `n`, `v` | Format buffer (`conform.nvim`; also formats on save) |

### Completion (nvim-cmp / LuaSnip)

| Key | Mode | Action |
|---|---|---|
| `<C-Space>` | `i` | Trigger completion |
| `<Tab>` | `i`, `s` | Next completion item / expand or jump forward in snippet |
| `<S-Tab>` | `i`, `s` | Previous completion item / jump backward in snippet |
| `<CR>` | `i` | Confirm selected completion item |
| `<C-e>` | `i` | Abort completion |
| `<C-b>` | `i` | Scroll documentation up |
| `<C-f>` | `i` | Scroll documentation down |

### Terminal (toggleterm)

*(Plugin is loaded only outside tmux; use tmux panes inside tmux)*

| Key | Mode | Action |
|---|---|---|
| `<C-\>` | `n`, `t` | Toggle terminal |
| `<leader>tt` | `n` | Toggle terminal |
| `<A-n>` | `n`, `t` | Create new terminal tab |
| `<leader>tn` | `n` | Create new terminal tab |
| `<C-PageDown>` | `n`, `t` | Next terminal tab |
| `<leader>tl` | `n` | Next terminal tab |
| `<C-PageUp>` | `n`, `t` | Previous terminal tab |
| `<leader>th` | `n` | Previous terminal tab |
| `<leader>tx` | `n` | Close current terminal |
| `:TermClose` | command | Close current terminal |

The terminal winbar tabs can also be clicked: left-click a tab to switch to it, left-click `+` to open a new one, middle-click a tab to close it.

### REST Client (kulala)

*(Plugin loads for `http` and `rest` filetypes; `<leader>re` works in both, the rest in `http`)*

| Key | Mode | Action |
|---|---|---|
| `<leader>re` | `n` | Select HTTP environment |
| `<leader>rs` | `n` | Send request under cursor |
| `<leader>ra` | `n` | Send all requests |
| `<leader>rr` | `n` | Replay last request |
| `]r` / `[r` | `n` | Jump to next / previous request |

### Git (gitsigns)

| Key | Mode | Action |
|---|---|---|
| `]h` / `[h` | `n` | Next / previous hunk |
| `<leader>hp` | `n` | Preview hunk |
| `<leader>hs` | `n` | Stage hunk |
| `<leader>hr` | `n` | Reset hunk |
| `<leader>hb` | `n` | Blame line (full) |

### UI & Themes

| Key | Mode | Action |
|---|---|---|
| `<leader>ut` | `n` | Choose colorscheme (`themery.nvim`) |
| `<leader>?` | `n` | Show buffer-local keymaps (`which-key`) |

### Leader Groups (`which-key`)

| Prefix | Group |
|---|---|
| `<leader>c` | Code |
| `<leader>f` | Find (Telescope) |
| `<leader>g` | Git / LSP |
| `<leader>h` | Git hunks |
| `<leader>r` | REST |
| `<leader>t` | Terminal |
| `<leader>u` | UI |

Press `<leader>` and wait to see all available key mappings dynamically categorized via `which-key`.

## Language Servers & Tools

Installed through Mason:
- **LSP:** `gopls`, `ts_ls`, `lua_ls`, `html`, `cssls`, `jsonls` (with SchemaStore), `emmet_language_server`, `pyright`, `ruff`, `djlsp`
- **Formatters:** `stylua`, `prettier`, `goimports`, `black`, `isort`, `djlint`
- **Linters:** `eslint_d`, `golangci-lint`, `tidy`, `djlint`

## Notes

- `:LspInfo` is aliased to `:checkhealth vim.lsp`.
- Plugin versions are pinned in `lazy-lock.json`. Run `:Lazy restore` to reproduce them.

## License

MIT
