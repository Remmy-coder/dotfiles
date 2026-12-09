-- Keep the code surface clean: no inline diagnostic text or underlines.
-- Diagnostics are still shown as gutter signs; read the message with hover:
--   K            -> diagnostic float if the line has one, otherwise LSP docs
--   <leader>cd   -> show diagnostics for the current line in a float
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = false,
        virtual_lines = false,
        underline = false,
        signs = true,
        update_in_insert = false,
        severity_sort = true,
      },
      servers = {
        ["*"] = {
          keys = {
            {
              "K",
              function()
                local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1
                if #vim.diagnostic.get(0, { lnum = lnum }) > 0 then
                  vim.diagnostic.open_float({ scope = "line", border = "rounded" })
                else
                  vim.lsp.buf.hover({ border = "rounded" })
                end
              end,
              desc = "Hover (diagnostic or docs)",
            },
          },
        },
      },
    },
  },
}
