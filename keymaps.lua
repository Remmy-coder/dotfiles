-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Restore single-key gd/gr, since Neovim 0.11+ core LSP keymaps moved
-- references behind the "gr" prefix (grr, gra, grn, gri, ...)
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definition" })
vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Goto References" })

-- Diagnostics are no longer printed inline. Show them on hover instead:
-- if the current line has a diagnostic, open it in a float; otherwise fall
-- back to the normal LSP hover (documentation/signature).
vim.keymap.set("n", "K", function()
  local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1
  if #vim.diagnostic.get(0, { lnum = lnum }) > 0 then
    vim.diagnostic.open_float({ scope = "line", border = "rounded" })
  else
    vim.lsp.buf.hover({ border = "rounded" })
  end
end, { desc = "Hover (diagnostic or docs)" })
