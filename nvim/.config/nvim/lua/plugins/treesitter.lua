-- ================================================================
-- TREESITTER: syntax parsing and highlighting
-- ================================================================

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    local ts = require("nvim-treesitter")

    -- minimal setup (uses defaults)
    ts.setup({})

    -- install parsers for your SRE stack
    ts.install({
      "lua",              -- neovim config
      "python",           -- automation scripts
      "bash",             -- shell scripts
      "terraform",        -- infrastructure as code
      "hcl",              -- terraform/nomad configs
      "json",             -- tfvars, package manifests, API responses
      "yaml",             -- kubernetes manifests, docker-compose, CI/CD
      "dockerfile",       -- container definitions
      "markdown",         -- documentation, runbooks
      "toml",             -- config files (pyproject.toml, cargo.toml)
      "vim",              -- vimscript (legacy configs)
      "vimdoc",           -- neovim help files
    })

    -- enable treesitter highlighting on file open
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
      pattern = "*",
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
