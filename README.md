# Neovim Configuration

A complete, modular Lua-based Neovim setup featuring Nightfly colors, file explorer, fuzzy finding, autocompletion, LSP, formatting, Treesitter syntax highlighting, and Git integration — updated for Neovim 0.13+.

## Preview

```text
┌────────────────────────┬─────────────────────────────────────────────────────────┐
│ ~/project/             │  components > AsciiSpace.tsx                            │
│ ▾ src/                 │   1  import React from "react";                         │
│   ▾ components/        │   2                                                     │
│      App.tsx          │   3  export function Space() {                          │
│      Header.tsx       │   4    const radius = 15;                               │
│    styles.css         │   5    return <canvas />;                               │
│  package.json         │   6  }                                                  │
│  README.md            │   ~                                                     │
├────────────────────────┴─────────────────────────────────────────────────────────┤
│ NORMAL │  main │ AsciiSpace.tsx                                  utf-8 │ 100%   │
└──────────────────────────────────────────────────────────────────────────────────┘
```

### Included Features
- **Theme & UI**: `vim-nightfly-guicolors`, `lualine.nvim`, `nvim-web-devicons`
- **Navigation & Search**: `nvim-tree.lua`, `telescope.nvim` (+ `telescope-fzf-native`), `vim-tmux-navigator`, `vim-maximizer`
- **Editing**: `vim-surround`, `vim-ReplaceWithRegister`, `Comment.nvim`, `nvim-autopairs`, `nvim-ts-autotag`
- **Code Intelligence**: `mason.nvim`, `nvim-lspconfig`, `lspsaga.nvim`, `nvim-cmp`, `LuaSnip`, `friendly-snippets`, `lspkind.nvim`
- **Formatting & Syntax**: `none-ls.nvim` (format on save with `prettier` / `stylua`), `nvim-treesitter`
- **Git**: `gitsigns.nvim` + Telescope Git pickers

## Prerequisites

- **Neovim** (`0.11+` / `0.13+`)
- **ripgrep** (`brew install ripgrep`) — required for Telescope live grep
- **A Nerd Font** configured in your terminal — required for file/LSP icons
- **Node.js / npm** & a C compiler (`cc`/`make`) — for LSP servers, formatters, and `telescope-fzf-native`

---

## Keybindings

> **Leader key:** `Space` (`<leader>`)

### Core & General
| Keymap | Mode | Action |
|---|---|---|
| `jk` | Insert | Exit Insert mode (`<Esc>`) |
| `Space nh` | Normal | Clear search highlights |
| `x` | Normal | Delete character without copying to register |
| `Space +` / `Space -` | Normal | Increment / decrement number under cursor |

### Windows, Splits & Tabs
| Keymap | Action |
|---|---|
| `Space sv` | Split window vertically |
| `Space sh` | Split window horizontally |
| `Space se` | Make split windows equal size |
| `Space sx` | Close current split window |
| `Space sm` | Maximize / restore current split (`vim-maximizer`) |
| `Ctrl-h / j / k / l` | Move focus between splits, explorer, and tmux panes |
| `Space to` | Open new tab |
| `Space tx` | Close current tab |
| `Space tn` / `Space tp` | Go to next / previous tab |

### Text Editing (`vim-surround`, `ReplaceWithRegister`, `Comment.nvim`)
| Keymap | Action |
|---|---|
| `ys<motion><char>` | Add surrounding (e.g. `ysiw"` wraps word in quotes) |
| `cs<old><new>` | Change surrounding (e.g. `cs"'` changes `"` to `'`) |
| `ds<char>` | Delete surrounding (e.g. `ds"` removes quotes) |
| `gr<motion>` | Replace text with register contents without overwriting register |
| `gcc` / `gbc` | Toggle line / block comment |
| `gc<motion>` | Comment lines matching motion (also works in Visual mode) |

### File Explorer (`nvim-tree`)
| Keymap | Action |
|---|---|
| `Space e` | Toggle file explorer |
| `Ctrl-h` / `Ctrl-l` | Switch focus between explorer and open file |
| `a` / `d` / `r` | Create / delete / rename file or folder (inside tree) |
| `x` / `c` / `p` | Cut / copy / paste file or folder (inside tree) |
| `H` / `R` / `?` | Toggle hidden files / refresh / show all tree keymaps |

### Fuzzy Finding & Git (`telescope.nvim`)
| Keymap | Action |
|---|---|
| `Space ff` | Find files in project |
| `Space fs` | Live grep text across project |
| `Space fc` | Grep string under cursor |
| `Space fb` | List open buffers |
| `Space fh` | Search Neovim help tags |
| `Space gc` | Browse Git commits |
| `Space gfc` | Browse Git commits for current file |
| `Space gb` | Browse and switch Git branches |
| `Space gs` | View Git status with diff preview |
| `Ctrl-j` / `Ctrl-k` | Next / previous result (inside Telescope) |
| `Ctrl-q` | Send selected results to quickfix list |
| `Ctrl-c` or `Esc Esc` | Close Telescope popup |

### Autocompletion (`nvim-cmp` + `LuaSnip`)
| Keymap (Insert mode) | Action |
|---|---|
| `Ctrl-j` / `Ctrl-k` | Next / previous suggestion |
| `Ctrl-Space` | Trigger completion menu |
| `Ctrl-f` / `Ctrl-b` | Scroll docs down / up |
| `Ctrl-e` | Abort / close completion menu |
| `Enter` | Confirm selected completion |

### LSP & Code Intelligence (`nvim-lspconfig` + `lspsaga.nvim`)
| Keymap | Action |
|---|---|
| `K` | Show hover documentation |
| `gd` | Peek definition in floating window (`Enter` to jump) |
| `gD` | Go to declaration |
| `gf` | Open Lspsaga finder (definitions & references) |
| `gi` | Go to implementation |
| `Space ca` | Show code actions |
| `Space rn` | Smart rename symbol |
| `Space D` / `Space d` | Show line / cursor diagnostics |
| `[d` / `]d` | Jump to previous / next diagnostic |
| `Space o` | Toggle code outline |
| `Space rs` | Restart LSP server |
