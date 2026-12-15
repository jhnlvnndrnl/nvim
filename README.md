# Neovim Configuration

A complete, modular Lua-based Neovim setup featuring Nightfly colors, file explorer, fuzzy finding, autocompletion, LSP, formatting, Treesitter syntax highlighting, and Git integration — updated for Neovim 0.13+.

## Included Features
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
