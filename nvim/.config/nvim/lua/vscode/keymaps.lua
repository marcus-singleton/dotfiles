-- ============================================================================
-- VS CODE KEYMAPS
-- Only loaded when vim.g.vscode is set (see init.lua) — vscode-neovim is the
-- editing engine here, no plugins/LSP are loaded, so every keymap below that
-- normally comes from a plugin (Telescope, Gitsigns, LSP) needs a VS Code
-- native command equivalent instead. Same leader keys as terminal Neovim —
-- see vs_code_neovim_sre_setup_guide's Keybind Reference Card for the full
-- side-by-side mapping this file implements.
-- ============================================================================

local vscode = require("vscode")

local function action(cmd)
  return function() vscode.action(cmd) end
end

-- File Navigation (replaces Telescope, lua/plugins/telescope.lua)
vim.keymap.set("n", "<leader>ff", action("workbench.action.quickOpen"), { desc = "Quick Open" })
vim.keymap.set("n", "<leader>fa", action("workbench.action.quickOpen"), { desc = "Quick Open" })
vim.keymap.set("n", "<leader>fg", action("workbench.action.findInFiles"), { desc = "Search in Files" })
vim.keymap.set("n", "<leader>fb", action("workbench.action.showAllEditors"), { desc = "Show All Editors" })
vim.keymap.set("n", "<leader>fh", action("workbench.action.showCommands"), { desc = "Command Palette" })
vim.keymap.set("n", "<leader>e", action("workbench.view.explorer"), { desc = "File Explorer" })

-- LSP / Code Intelligence (replaces lua/lsp/keymaps.lua)
vim.keymap.set("n", "gd", action("editor.action.revealDefinition"), { desc = "Go to Definition" })
vim.keymap.set("n", "gD", action("editor.action.revealDeclaration"), { desc = "Go to Declaration" })
vim.keymap.set("n", "gh", action("editor.action.showHover"), { desc = "Show Hover" })
vim.keymap.set("n", "grr", action("editor.action.goToReferences"), { desc = "Go to References" })
vim.keymap.set("n", "grn", action("editor.action.rename"), { desc = "Rename Symbol" })
vim.keymap.set("n", "gra", action("editor.action.quickFix"), { desc = "Quick Fix" })
vim.keymap.set("n", "<leader>fo", action("editor.action.formatDocument"), { desc = "Format Document" })
vim.keymap.set("n", "]d", action("editor.action.marker.next"), { desc = "Next Problem" })
vim.keymap.set("n", "[d", action("editor.action.marker.prev"), { desc = "Previous Problem" })

-- Git (replaces lua/plugins/gitsigns.lua — <leader>gb needs the GitLens extension, not yet installed)
vim.keymap.set("n", "]c", action("workbench.action.editor.nextChange"), { desc = "Next Change" })
vim.keymap.set("n", "[c", action("workbench.action.editor.previousChange"), { desc = "Previous Change" })
vim.keymap.set("n", "<leader>gb", action("gitlens.toggleFileBlame"), { desc = "Toggle Git Blame" })
vim.keymap.set("n", "<leader>gd", action("git.openChange"), { desc = "Open Change" })
vim.keymap.set("n", "<leader>gs", action("git.stageSelectedRanges"), { desc = "Stage Selection" })
vim.keymap.set("n", "<leader>gr", action("git.revertSelectedRanges"), { desc = "Revert Selection" })

-- Windows & Navigation (replaces the floating terminal in core/autocmds.lua and buffer
-- cycling in core/keymaps.lua — both unavailable in VS Code mode. Originally assumed
-- <C-h/j/k/l> and <leader>sv/sh didn't need overrides here since vscode-neovim documents
-- native translation of vim window/split commands to VS Code editor-group commands — that
-- turned out to only hold for interactive typing, not mapped/scripted invocation, confirmed
-- 2026-08-29 for both :vsplit/:split (core/keymaps.lua's string-mapping did nothing despite
-- typing :vsplit by hand working) and <C-w>h-style window-focus motions. All six now get
-- explicit overrides here, same action() pattern as everything else in this file, rather
-- than relying on translation that only works when a human types the command directly.
vim.keymap.set("n", "<leader>sv", action("workbench.action.splitEditorRight"), { desc = "Split Editor Right" })
vim.keymap.set("n", "<leader>sh", action("workbench.action.splitEditorDown"), { desc = "Split Editor Down" })
vim.keymap.set("n", "<C-h>", action("workbench.action.focusLeftGroup"), { desc = "Focus editor group left" })
vim.keymap.set("n", "<C-j>", action("workbench.action.focusBelowGroup"), { desc = "Focus editor group below" })
vim.keymap.set("n", "<C-k>", action("workbench.action.focusAboveGroup"), { desc = "Focus editor group above" })
vim.keymap.set("n", "<C-l>", action("workbench.action.focusRightGroup"), { desc = "Focus editor group right" })
-- One-way in practice, not a bug: vscode-neovim only captures keystrokes when an editor
-- has focus, so this only ever fires from the editor (opens + focuses the terminal).
-- Once focus is actually inside the terminal panel, <leader>t is typed literally into the
-- shell instead of reaching this mapping — there's no way for it to also close the panel.
-- To close from inside the terminal, use VS Code's native toggle instead: Ctrl+` (backtick),
-- which bypasses vscode-neovim entirely and works regardless of what has focus.
vim.keymap.set("n", "<leader>t", action("workbench.action.terminal.toggleTerminal"), { desc = "Toggle Terminal" })
vim.keymap.set("n", "<leader>bn", action("workbench.action.nextEditor"), { desc = "Next Editor" })
vim.keymap.set("n", "<leader>bp", action("workbench.action.previousEditor"), { desc = "Previous Editor" })
vim.keymap.set("n", "<leader>bd", action("workbench.action.closeActiveEditor"), { desc = "Close Active Editor" })
