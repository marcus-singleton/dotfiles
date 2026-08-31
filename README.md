# dotfiles

Personal config, managed with [GNU Stow](https://www.gnu.org/software/stow/). One package per directory; stowing a package symlinks it into `$HOME`.

## Usage

**Fresh machine, one command** (after installing [Homebrew](https://brew.sh) yourself — bootstrapping that is left out deliberately, since it touches Xcode Command Line Tools):

```bash
git clone https://github.com/marcus-singleton/dotfiles.git ~/dotfiles
~/dotfiles/bootstrap.sh
```

Installs GNU Stow, stows all 4 packages, sets up node (brew on Apple Silicon; the official nodejs.org tarball on Intel, checksum-verified — see the `nvim/` note below for why), and installs VS Code extensions if `code` is on `PATH`.

**One package at a time:**

```bash
cd ~/dotfiles
stow <package>      # e.g. stow nvim
```

## Packages

- **`nvim/`** — Neovim config (`~/.config/nvim`). Neovim 0.11 native LSP API, `lazy.nvim` plugin manager (`lazy-lock.json` pins every plugin to a commit hash — see the file's own header comment), `mason.nvim`/`mason-lspconfig`/`mason-tool-installer` for all LSP/formatter/linter binaries. Serves both standalone terminal Neovim and VS Code via the `vscode-neovim` extension (branches on `vim.g.vscode` in `init.lua`).

  **Prerequisite:** a working `node`/`npm` — several Mason packages install via npm. On an Intel Mac, `brew install node` has no bottle and falls back to an hours-long source build; install the official tarball from [nodejs.org](https://nodejs.org/) instead and add it to `PATH` (see the note at the top of `~/.bash_profile`).

- **`vscode/`** — `settings.json` + `keybindings.json` (`~/Library/Application Support/Code/User/`). Gruvbox theme, `vscode-neovim` affinity setting, `bash` as the default integrated-terminal profile. Only these two files are stowed — everything else in `Code/User/` (extension state, workspace storage, snippets) stays untracked local state, not symlinked.

  After stowing, run `scripts/install-vscode-extensions.sh` to install every extension listed in `scripts/vscode-extensions.txt` (currently 21 — vscode-neovim, GitLens, Terraform, Docker/Containers, Kubernetes Tools, Python+Pylance+debugpy, Remote-SSH/Containers, YAML (Red Hat), Gruvbox/Material Icon themes, Jupyter, bash-debug, Code Runner).

- **`bash/`** — `.bash_profile`, `.bashrc`, `.config/.bashrc` (`~/`). Preserves the existing two-hop structure: `.bash_profile` sources `~/.bashrc`, which is itself a symlink to `.config/.bashrc` (the real content — pyenv, starship prompt, 1Password completion, aliases). The `.bashrc` symlink is stowed as part of the package, not left as manual local state, so `stow bash` reproduces the full chain on a fresh machine. `.bash_profile` also carries the `node`/`npm` `PATH` export (see the `nvim/` prerequisite above) and the Docker CLI + 1Password SSH agent setup.

- **`tmux/`** — `tmux.conf` (`~/.config/tmux/`, XDG path — not `~/.tmux.conf`). Built-ins only, deliberately no plugin manager (no TPM/resurrect/etc — kept frictionless for SSH work onto other hosts). Gruvbox theme matching Alacritty, vi copy-mode, smart pane switching that forwards `<C-h/j/k/l>` into Neovim's native window mappings when the active pane is running it, `set-clipboard on` (OSC 52 — works both locally and forwarded through SSH to a remote tmux session, unlike a local `pbcopy` pipe would).
