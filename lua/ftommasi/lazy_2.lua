-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Basic settings
vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- Plugins
require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    -- Harpoon
    {
      "ThePrimeagen/harpoon",
      branch = "harpoon2",
      dependencies = { "nvim-lua/plenary.nvim" },
      keys = {
        { "<leader>ha", function() require("harpoon"):list():add() end, desc = "Harpoon Add" },
        { "<leader>hh", function() require("harpoon").ui:toggle_quick_menu(require("harpoon"):list()) end, desc = "Harpoon Menu" },
        { "<leader>1", function() require("harpoon"):list():select(1) end },
        { "<leader>2", function() require("harpoon"):list():select(2) end },
        { "<leader>3", function() require("harpoon"):list():select(3) end },
        { "<leader>4", function() require("harpoon"):list():select(4) end },
      },
    },

    -- Git blame
    {
      "f-person/git-blame.nvim",
      event = "VeryLazy",
      keys = {
        { "<leader>gb", "<cmd>GitBlameToggle<cr>", desc = "Toggle Git Blame" },
      },
    },

    -- Rust tools
    {
      "mrcjkb/rustaceanvim",
      version = "^7",
      ft = { "rust" },
      init = function()
        vim.g.rustaceanvim = {
          server = {
            default_settings = {
              ["rust-analyzer"] = {
                check = { command = "clippy" },
                cargo = { allTargets = false },
              },
            },
          },
        }
      end,
    },
  },

  defaults = { lazy = false },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = { enabled = false },
})

-- Telescope shortcuts (already included in LazyVim)
local map = vim.keymap.set
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>")
