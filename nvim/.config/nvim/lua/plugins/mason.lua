-- ============================================================================
-- MASON: LSP server installer
-- Handles downloading and managing language server binaries
-- mason-lspconfig bridges Mason package names ↔ LSP server names
-- ============================================================================

return {
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",     -- provides server config defaults
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",                -- lua (neovim config)
          "pyright",               -- python (automation scripts)
          "bashls",                -- bash (shell scripts)
          "terraformls",           -- terraform (IaC)
          "yamlls",                -- yaml (k8s manifests, CI/CD, docker-compose)
          "jsonls",                -- json
          "marksman",              -- markdown
          "dockerls",              -- dockerfile
          "ansiblels",             -- ansible playbooks/roles
        },
      })
    end,
  },
  {
    -- Installs non-LSP CLI tools (formatters/linters) through the same Mason registry,
    -- so conform.nvim/nvim-lint don't depend on anything hand-installed on this Mac.
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    config = function()
      require("mason-tool-installer").setup({
        ensure_installed = {
          "stylua",       -- lua formatter
          "black",        -- python formatter
          "shfmt",        -- shell formatter
          "jq",           -- json formatter
          "yamlfmt",      -- yaml formatter
          "prettier",     -- markdown formatter
          "tflint",       -- terraform linter
          "ansible-lint", -- ansible linter
        },
      })
    end,
  },
}
