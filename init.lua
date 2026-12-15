-- Neovim 0.13+ compatibility shims for packer.nvim and older plugins
vim.tbl_islist = vim.tbl_islist or vim.islist
vim.tbl_flatten = vim.tbl_flatten or function(t)
  return vim.iter(t):flatten():totable()
end

require("null.plugins-setup")
require("null.core.options")
require("null.core.keymaps")
require("null.core.colorscheme")
require("null.plugins.comment")
require("null.plugins.nvim-tree")
require("null.plugins.lualine")
require("null.plugins.telescope")
require("null.plugins.nvim-cmp")
require("null.plugins.lsp.mason")
require("null.plugins.lsp.lspsaga")
require("null.plugins.lsp.lspconfig")
require("null.plugins.lsp.null-ls")
require("null.plugins.autopairs")
require("null.plugins.treesitter")
require("null.plugins.gitsigns")
