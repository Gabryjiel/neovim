vim.g.mapleader = " "

vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Remap for dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Diagnostic keymaps
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic message" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic message" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>Q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename" })

-- Disable arrow keys
for _, mode in pairs({ "n", "i", "v", "x" }) do
  for _, key in pairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
    vim.keymap.set(mode, key, "<nop>")
  end
end

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
vim.keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

vim.keymap.set(
  "n",
  "<leader>hl",
  [[(&hls && v:hlsearch ? ':nohls' : ':set hls')."\n" <BAR> redraw<CR>]],
  { silent = true, expr = true, desc = "Toggle search highlighting" }
)

vim.keymap.set(
  { "n", "t" },
  "<M-t>",
  (function()
    local buf, win = nil, nil
    local was_insert = true
    local cfg = function()
      return {
        relative = "editor",
        width = math.floor(vim.o.columns * 0.8),
        height = math.floor(vim.o.lines * 0.8),
        row = math.floor(vim.o.lines * 0.1),
        col = math.floor(vim.o.columns * 0.1),
        style = "minimal",
        border = "rounded",
      }
    end
    return function()
      buf = (buf and vim.api.nvim_buf_is_valid(buf)) and buf or nil
      win = (win and vim.api.nvim_win_is_valid(win)) and win or nil
      if not buf and not win then
        vim.cmd("split | terminal")
        buf = vim.api.nvim_get_current_buf()
        vim.api.nvim_win_close(vim.api.nvim_get_current_win(), true)
        win = vim.api.nvim_open_win(buf, true, cfg())
      elseif not win and buf then
        win = vim.api.nvim_open_win(buf, true, cfg())
      elseif win then
        was_insert = vim.api.nvim_get_mode().mode == "t"
        return vim.api.nvim_win_close(win, true)
      end
      if was_insert then vim.cmd("startinsert") end
    end
  end)(),
  { desc = "Toggle float terminal" }
)
