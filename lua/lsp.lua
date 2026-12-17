vim.lsp.enable({
  "bashls",
  "biome",
  "clangd",
  "css_variables",
  "cssls",
  "cssmodules_ls",
  "denols",
  "docker_compose_language_service",
  "docker_language_server",
  "eslint",
  "gopls",
  "html",
  "hyprls",
  "intelephense",
  "jsonls",
  "lua_ls",
  "oxfmt",
  "oxlint",
  "pyright",
  "rust_analyzer",
  "stylua",
  "taplo",
  "tinymist",
  -- "ts_ls",
  "tsgo",
  "vue_ls",
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf, silent = true }

    opts.desc = "Go to definition"
    vim.keymap.set("n", "grd", vim.lsp.buf.definition, opts)

    opts.desc = "Go to declaration"
    vim.keymap.set("n", "grD", vim.lsp.buf.declaration, opts)

    opts.desc = "Format using attached LSPs"
    vim.keymap.set("n", "grf", vim.lsp.buf.format, opts)

    opts.desc = "List all the subtypes of the symbol"
    vim.keymap.set("n", "grh", vim.lsp.buf.typehierarchy, opts)

    opts.desc = "List all LSP symbols"
    vim.keymap.set("n", "grs", vim.lsp.buf.document_symbol, opts)

    opts.desc = "Show hover information"
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  end,
})
