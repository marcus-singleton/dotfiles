-- ============================================================================
-- LSP KEYMAPS & COMPLETION (via LspAttach autocmd)
--
-- Neovim 0.11 provides these DEFAULT LSP keymaps (you get these for free):
--   grn  → rename symbol
--   gra  → code action
--   grr  → find references
--   gri  → find implementation
--   gO   → document symbols
--   C-s  → signature help (insert mode)
--
-- Below we add a few more that are useful for SRE/infrastructure work.
-- ============================================================================

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    local buf = args.buf

    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
    end

    -- Navigation
    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    map("n", "gh", vim.lsp.buf.hover, "Hover documentation")

    -- Formatting (conform.nvim if a formatter is configured for this filetype,
    -- otherwise falls back to the attached LSP's formatter)
    map("n", "<leader>fo", function()
      require("conform").format({ async = true, lsp_format = "fallback" })
    end, "Format file")

    -- Diagnostics
    map("n", "<leader>dd", vim.diagnostic.open_float, "Show diagnostic details")
    map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
    map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")

    -- Enable built-in LSP completion (Neovim 0.11+, no plugins needed)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, buf, { autotrigger = true })
    end
  end,
})

-- Diagnostic display configuration
vim.diagnostic.config({
  virtual_text = {
    spacing = 4,
    prefix = "●",
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
  },
})
