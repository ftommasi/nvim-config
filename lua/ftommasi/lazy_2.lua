
-- Leader
vim.g.mapleader = " "
vim.g.lazyvim_no_default_keymaps = true
vim.g.maplocalleader = "\\"

-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.shortmess:append("I")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    -- Use Telescope and nvim-cmp
    { import = "lazyvim.plugins.extras.editor.telescope" },
    { import = "lazyvim.plugins.extras.coding.nvim-cmp" },
    { import = "lazyvim.plugins.extras.coding.luasnip" },

    -- Colorscheme
    { "rose-pine/neovim", name = "rose-pine" },

    -- Editing
    { "lervag/vimtex", ft = "tex" },
    { "ThePrimeagen/harpoon", version = "v1" },
    { "mbbill/undotree", cmd = "UndotreeToggle" },

    -- Git
    { "tpope/vim-fugitive", cmd = { "Git", "G" } },
    { "f-person/git-blame.nvim" },

    -- LSP
    {
      "neovim/nvim-lspconfig",
      opts = {
        servers = {
          rust_analyzer = {
            settings = {
              ["rust-analyzer"] = {
                check = { command = "clippy" },
                cargo = { allTargets = false },
              },
            },
          },
          texlab = {},
        },
      },
    },

    -- Disable explorer and dashboard
    {
      "folke/snacks.nvim",
      opts = {
        dashboard = { enabled = false },
        explorer = { enabled = false },
      },
    },
    { "nvim-neo-tree/neo-tree.nvim", enabled = false },
  },

  checker = { enabled = false },
})

-- Keymaps
local map = vim.keymap.set

-- Telescope
local builtin = require("telescope.builtin")
map("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
map("n", "<C-p>", builtin.git_files, { desc = "Git files" })
map("n", "<leader>ps", function()
  builtin.grep_string({ search = vim.fn.input("Grep > ") })
end, { desc = "Grep string" })

-- Harpoon v1
local mark = require("harpoon.mark")
local ui = require("harpoon.ui")

map("n", "<leader>a", mark.add_file, { desc = "Harpoon add file" })
map("n", "<C-f>", ui.toggle_quick_menu, { desc = "Harpoon menu" })

map("n", "<C-q>", function() ui.nav_file(1) end, { desc = "Harpoon file 1" })
map("n", "<C-w>", function() ui.nav_file(2) end, { desc = "Harpoon file 2" })
map("n", "<C-e>", function() ui.nav_file(3) end, { desc = "Harpoon file 3" })
map("n", "<C-r>", function() ui.nav_file(4) end, { desc = "Harpoon file 4" })

-- LSP
local opts = { noremap = true, silent = true }

map("n", "gd", vim.lsp.buf.definition, opts)
map("n", "K", vim.lsp.buf.hover, opts)
map("n", "<leader>vws", vim.lsp.buf.workspace_symbol, opts)
map("n", "<leader>vd", vim.diagnostic.open_float, opts)
map("n", "]d", vim.diagnostic.goto_next, opts)
map("n", "[d", vim.diagnostic.goto_prev, opts)
map("n", "<leader>vca", vim.lsp.buf.code_action, opts)
map("n", "<leader>vrr", vim.lsp.buf.references, opts)
map("n", "<leader>vrn", vim.lsp.buf.rename, opts)
map("n", "<C-h>", vim.lsp.buf.signature_help, opts)

-- Misc
map("n", "<leader>pv", vim.cmd.Ex, { desc = "File explorer" })
map("n", "<leader>pp", function()
  vim.opt.relativenumber = false
end, { desc = "Disable relative numbers" })
map("n", "<leader>po", function()
  vim.opt.relativenumber = true
end, { desc = "Enable relative numbers" })
