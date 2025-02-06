vim.g.mapleader = " "
vim.keymap.set("n","<leader>pv",vim.cmd.Ex) --In normal mode, press <Space>-><p>-><v> to open NetRW as if typing :Ex
vim.keymap.set("n","<leader>pp",vim.cmd("set nornu")) --Easy way to remove relative numbers, useful for screenshots or presenting
vim.keymap.set("n","<leader>po",vim.cmd("set rnu")) --Easy way to remove relative numbers, useful for screenshots or presenting
--vim.keymap.set("n","<leader>rt",vim.cmd("e ~\\AppData\\Local\\nvim\\")) --I'm trying to come up with a remap to open netrw in my neovim root dir
