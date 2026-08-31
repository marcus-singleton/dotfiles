# Neovim Config Setup

## Prerequisites

```bash
# Neovim 0.11+ (required for native LSP API)
brew install neovim

# Telescope dependencies
brew install ripgrep fd

# Verify versions
nvim --version    # should be 0.11+
rg --version
fd --version
```

## Installation

```bash
# Back up existing config if needed
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak

# Clone your dotfiles (adjust to your repo)
# Then symlink or copy the nvim-config directory:
cp -r nvim-config ~/.config/nvim
```

## First Launch

```bash
nvim
```

On first launch, lazy.nvim will:
1. Bootstrap itself (download from GitHub)
2. Install all plugins
3. Treesitter will compile parsers (takes ~30 seconds)
4. Mason will download LSP servers (takes ~1-2 minutes)

You'll see installation progress. Wait for it to finish, then restart Neovim.

## Verify Everything Works

```bash
# Check plugin status
:Lazy

# Check LSP server status
:Mason

# Check treesitter parsers
:TSInstallInfo

# Check LSP health
:checkhealth lsp

# Check overall health
:checkhealth
```

## Keybind Reference

### File Navigation
| Key | Action |
|-----|--------|
| `<leader>ff` | Find files (git-tracked) |
| `<leader>fa` | Find all files |
| `<leader>fg` | Live grep across project |
| `<leader>fb` | Find open buffers |
| `<leader>fh` | Search help docs |
| `<leader>e`  | File explorer (netrw) |

### Harpoon (Quick File Switching)
| Key | Action |
|-----|--------|
| `<leader>a`  | Add file to harpoon list |
| `<C-e>`      | Open harpoon menu |
| `<C-n>`      | Next harpoon file |
| `<C-p>`      | Previous harpoon file |
| `<leader>1-4`| Jump to harpoon slot |

### LSP
| Key | Action |
|-----|--------|
| `gd`          | Go to definition |
| `gD`          | Go to declaration |
| `gh`          | Hover documentation |
| `grn`         | Rename symbol (0.11 default) |
| `gra`         | Code action (0.11 default) |
| `grr`         | Find references (0.11 default) |
| `<leader>fo`  | Format file |
| `<leader>dd`  | Show diagnostic details |
| `]d` / `[d`   | Next/previous diagnostic |

### Git (Gitsigns)
| Key | Action |
|-----|--------|
| `]c` / `[c`   | Next/previous git hunk |
| `<leader>gs`   | Stage hunk |
| `<leader>gr`   | Reset hunk |
| `<leader>gp`   | Preview hunk |
| `<leader>gb`   | Toggle inline blame |
| `<leader>gd`   | Diff this file |

### Windows & Navigation
| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Move between windows |
| `<leader>sv`   | Vertical split |
| `<leader>sh`   | Horizontal split |
| `<A-j>` / `<A-k>` | Move line up/down |
| `<leader>t`    | Floating terminal |

### Buffers & Tabs
| Key | Action |
|-----|--------|
| `<leader>bn/bp` | Next/previous buffer |
| `<leader>bd`    | Smart close buffer/tab |
| `<leader>tn`    | New tab |
| `<leader>tx`    | Close tab |

## Plugin Update Workflow

```bash
# 1. Update plugins
:Lazy update

# 2. Test that nothing broke

# 3. Commit the updated lockfile
cd ~/.config/nvim
git add lazy-lock.json
git commit -m "chore: update plugin versions"
```

Never auto-update plugins. Treat this like a dependency update in production.

## File Structure

```
~/.config/nvim/
├── init.lua                  # Entry point
├── lazy-lock.json            # Pinned plugin versions (commit this)
├── lua/
│   ├── core/
│   │   ├── options.lua       # vim.opt settings
│   │   ├── keymaps.lua       # Non-plugin keymaps
│   │   ├── autocmds.lua      # Autocommands, terminal, tabs
│   │   └── statusline.lua    # Custom statusline
│   ├── plugins/
│   │   ├── colors.lua        # Gruvbox colorscheme
│   │   ├── telescope.lua     # Fuzzy finder
│   │   ├── treesitter.lua    # Syntax parsing
│   │   ├── harpoon.lua       # Quick file switching
│   │   ├── gitsigns.lua      # Git integration
│   │   └── mason.lua         # LSP server installer
│   └── lsp/
│       ├── servers.lua       # Language server configs (native 0.11 API)
│       └── keymaps.lua       # LSP keybinds + completion
```

## Language Servers

| Server | Language | Used For |
|--------|----------|----------|
| lua_ls | Lua | Neovim config |
| pyright | Python | Automation scripts |
| bashls | Bash/Shell | Deployment scripts |
| terraformls | Terraform/HCL | Infrastructure as code |
| yamlls | YAML | K8s manifests, docker-compose, CI/CD |

## YAML Schema Detection

yamlls is configured to auto-detect schemas for:
- `*.k8s.yaml` → Kubernetes manifests
- `.github/workflows/*` → GitHub Actions
- `docker-compose*.yml` → Docker Compose
- `kustomization.yml` → Kustomize

For other YAML files, yamlls uses schemastore.org for automatic detection.
