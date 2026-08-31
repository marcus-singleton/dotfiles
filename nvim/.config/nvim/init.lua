-- ================================================================================================
-- Marcus's Neovim Configuration
-- Philosophy: Privacy-first, keyboard-driven, SRE-ready, portable via dotfiles repo
--
-- Plugin security: lazy-lock.json pins every plugin to a specific commit hash.
-- Updates only happen when you explicitly run :Lazy update and commit the new lockfile.
--
-- Serves two editors from one config (see vs_code_neovim_sre_setup_guide in the vault):
-- standalone terminal Neovim gets the full plugin/LSP stack; VS Code (via the vscode-neovim
-- extension, which sets vim.g.vscode) gets options/keymaps only — VS Code's own extensions
-- handle the rest. Same leader keys, same muscle memory, different backends.
-- ================================================================================================

-- Shared in both editors
require("core.options")
require("core.keymaps")

if vim.g.vscode then
  -- VS Code mode: no plugins, no LSP — vscode-neovim is the editing engine only.
  -- pcall guards against lua/vscode/keymaps.lua not existing yet.
  pcall(require, "vscode.keymaps")
else
  -- Terminal mode: full desktop config
  require("core.autocmds")
  require("core.statusline")

  -- Bootstrap lazy.nvim plugin manager
  local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
  if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
      "git", "clone",
      "--filter=blob:none",
      "https://github.com/folke/lazy.nvim.git",
      "--branch=stable",
      lazypath,
    })
  end
  vim.opt.rtp:prepend(lazypath)

  -- Load plugins (each file in lua/plugins/ returns a lazy.nvim spec table)
  require("lazy").setup("plugins", {
    change_detection = { notify = false },    -- don't nag about config changes
    checker = { enabled = false },            -- don't auto-check for plugin updates
  })

  -- LSP configuration (runs after plugins are loaded so Mason's PATH is set)
  require("lsp.servers")
  require("lsp.keymaps")
end
