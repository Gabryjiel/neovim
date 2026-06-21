local telescope = require("telescope")
local pickers = require("telescope.builtin")

telescope.setup({})

vim.keymap.set("n", "<leader> ", pickers.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>,", pickers.buffers, { desc = "Open active buffers" })
vim.keymap.set("n", "<leader>sg", pickers.live_grep, { desc = "Grep on files" })
vim.keymap.set("n", "<leader>sc", pickers.colorscheme, { desc = "Search colorschemes" })
