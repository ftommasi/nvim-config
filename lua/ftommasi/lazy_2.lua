-- ============================================================
-- LazyVim - Minimal Configuration
-- ============================================================

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.shortmess:append("I")

-- Use Telescope and nvim-cmp
vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_cmp = "nvim-cmp"

-- ============================================================
-- Bootstrap lazy.nvim
-- ============================================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

-- ============================================================
-- Plugins
-- ============================================================

require("lazy").setup({
  spec = {
    -- LazyVim core
    {
      "LazyVim/LazyVim",
      opts = {
        defaults = {
          keymaps = false,
        },
      },
    },

    { import = "lazyvim.plugins" },

    -- Telescope
    { import = "lazyvim.plugins.extras.editor.telescope" },

    -- Completion and snippets
    { import = "lazyvim.plugins.extras.coding.nvim-cmp" },
    { import = "lazyvim.plugins.extras.coding.luasnip" },

    -- Colorscheme
    { "rose-pine/neovim",                                name = "rose-pine" },

    -- Editing
    { "lervag/vimtex",                                   ft = "tex" },
    -- Harpoon 2
    {
      "ThePrimeagen/harpoon",
      branch = "harpoon2",
      dependencies = {
        "nvim-lua/plenary.nvim",
      },
      config = function()
        local harpoon = require("harpoon")

        harpoon:setup()

        local map = vim.keymap.set

        -- Pin current file
        map("n", "<leader>a", function()
          harpoon:list():add()
        end, { desc = "Harpoon: Add file" })

        -- View pinned files
        map("n", "<leader>f", function()
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end, { desc = "Harpoon: Show files" })

        -- Quick navigation
        map("n", "<C-q>", function()
          harpoon:list():select(1)
        end, { desc = "Harpoon: File 1" })

        map("n", "<C-w>", function()
          harpoon:list():select(2)
        end, { desc = "Harpoon: File 2" })

        map("n", "<C-e>", function()
          harpoon:list():select(3)
        end, { desc = "Harpoon: File 3" })

        map("n", "<C-r>", function()
          harpoon:list():select(4)
        end, { desc = "Harpoon: File 4" })
      end,
    },

    { "mbbill/undotree",        cmd = "UndotreeToggle" },

    -- Git
    { "tpope/vim-fugitive",     cmd = { "Git", "G" } },
    { "f-person/git-blame.nvim" },

    -- Mason
    {
      "mason-org/mason.nvim",
      opts = {
        ensure_installed = {
          "rust-analyzer",
          "texlab",
        },
      },
    },

    -- LSP
    {
      "neovim/nvim-lspconfig",
      opts = {
        servers = {
          rust_analyzer = {
            settings = {
              ["rust-analyzer"] = {
                check = {
                  command = "clippy",
                },
                cargo = {
                  allTargets = false,
                },
              },
            },
          },
          texlab = {},
        },
      },
    },

    -- Disable dashboard and file explorers
    {
      "folke/snacks.nvim",
      opts = {
        dashboard = { enabled = false },
        explorer = { enabled = false },
      },
    },

    {
      "nvim-neo-tree/neo-tree.nvim",
      enabled = false,
    },
  },

  checker = {
    enabled = false,
  },
})

-- ============================================================
-- Keybindings
-- ============================================================

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Telescope
local builtin = require("telescope.builtin")

map("n", "<leader>pf", builtin.find_files, {
  desc = "Find files",
})

map("n", "<C-p>", builtin.git_files, {
  desc = "Git files",
})

map("n", "<leader>ps", function()
  builtin.grep_string({
    search = vim.fn.input("Grep > "),
  })
end, {
  desc = "Grep string",
})

-- LSP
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

-- Git blame
map("n", "<leader>gb", "<cmd>GitBlameToggle<cr>", {
  desc = "Toggle Git Blame",
})

-- Miscellaneous
map("n", "<leader>pv", vim.cmd.Ex, {
  desc = "NetRW",
})

map("n", "<leader>pp", function()
  vim.opt.relativenumber = false
end, {
  desc = "Disable relative numbers",
})

map("n", "<leader>po", function()
  vim.opt.relativenumber = true
end, {
  desc = "Enable relative numbers",
})
