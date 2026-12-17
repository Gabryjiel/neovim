local gh = function(x) return "https://github.com/" .. x end

-- vim.api.nvim_create_autocmd("PackChanged", {
--   callback = function(ev)
--     local name = ev.data.spec.name
--
--     if name == "blink.cmp" then
--       vim.notify("Building blink.cmp", vim.log.levels.INFO)
--       local obj = vim.system({ "cargo", "build", "--release" }, { cwd = ev.data.path }):wait()
--
--       if obj.code == 0 then
--         vim.notify("Building blink.cmp done", vim.log.levels.INFO)
--       else
--         vim.notify("Building blink.cmp failed", vim.log.levels.ERROR)
--       end
--     end
--
--     require("nvim-treesitter").update()
--   end,
-- })

vim.pack.add({
  { src = gh("nvim-lua/plenary.nvim") },
  { src = gh("FabijanZulj/blame.nvim") },
  -- { src = gh("xzbdmw/colorful-menu.nvim") },
  -- { src = gh("saghen/blink.lib") },
  -- { src = gh("saghen/blink.cmp") },
  { src = gh("norcalli/nvim-colorizer.lua") },
  { src = gh("catppuccin/nvim") },
  { src = gh("lewis6991/gitsigns.nvim") },
  { src = gh("nvim-lualine/lualine.nvim") },
  { src = gh("mason-org/mason.nvim") },
  { src = gh("nvim-mini/mini.pairs") },
  { src = gh("nvim-mini/mini.surround") },
  { src = gh("nvim-mini/mini.move") },
  { src = gh("nvim-mini/mini.splitjoin") },
  { src = gh("nvim-mini/mini.completion") },
  { src = gh("nvim-mini/mini.icons") },
  { src = gh("mikavilpas/yazi.nvim") },
  { src = gh("folke/which-key.nvim") },
  { src = gh("nvim-telescope/telescope.nvim") },
  -- { src = gh("nvim-tree/nvim-web-devicons") },
  { src = gh("folke/lazydev.nvim") },
  { src = gh("arborist-ts/arborist.nvim") },
})

require("lazydev").setup()
require("mason").setup()
require("blame").setup()
require("colorizer").setup({ "css" })
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.icons").setup()
MiniIcons.tweak_lsp_kind()
-- require("nvim-web-devicons").setup()
require("mini.move").setup()
require("mini.splitjoin").setup()
require("arborist").setup()

-- require("plugins/blink-cmp")
require("plugins/lualine")
require("plugins/telescope")
require("plugins/gitsigns")
require("plugins/which-key")
require("plugins/yazi")

local opts = {
  filtersort = function(items, base)
    local res = {}
    for _, item in ipairs(items) do
      local text = item.filterText or item.label or ''
      if vim.startswith(text, base) then
        table.insert(res, item)
      end
    end
    table.sort(res, function(a, b)
      return (a.label or ''):lower() < (b.label or ''):lower()
    end)
    return res
  end,
  kind_priority = { Text = 9, Snippet = 10, Field = 12, Method = 11 },
}

local process_items = function(items, base)
  return MiniCompletion.default_process_items(items, base, opts)
end

require('mini.completion').setup({
  lsp_completion = { process_items = process_items },
})
