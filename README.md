# dotfiles

Personal config, managed with [GNU Stow](https://www.gnu.org/software/stow/). One package per directory; stowing a package symlinks it into `$HOME`.

## Usage

```bash
brew install stow
cd ~/dotfiles
stow <package>      # e.g. stow nvim
```

## Packages

- **`nvim/`** — Neovim config (`~/.config/nvim`). Neovim 0.11 native LSP API, `lazy.nvim` plugin manager (`lazy-lock.json` pins every plugin to a commit hash — see the file's own header comment), `mason.nvim`/`mason-lspconfig`/`mason-tool-installer` for all LSP/formatter/linter binaries. Serves both standalone terminal Neovim and VS Code via the `vscode-neovim` extension (branches on `vim.g.vscode` in `init.lua`).

  **Prerequisite:** a working `node`/`npm` — several Mason packages install via npm. On an Intel Mac, `brew install node` has no bottle and falls back to an hours-long source build; install the official tarball from [nodejs.org](https://nodejs.org/) instead and add it to `PATH` (see the note at the top of `~/.bash_profile`).

More packages (`bash/`, `vscode/`, `tmux/`) planned — see the dotfiles portability project in my notes.
