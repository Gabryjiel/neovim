local nvim_treesitter = require("nvim-treesitter")

nvim_treesitter.install({
  "bash",
  "typescript",
  "c",
  "css",
  "cpp",
  "go",
  "lua",
  "python",
  "rust",
  "tsx",
  "javascript",
  "typescript",
  "vimdoc",
  "vim",
  "bash",
  "toml",
  "php",
  "vue",
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  callback = function() vim.treesitter.start() end,
})
