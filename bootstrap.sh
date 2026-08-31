#!/usr/bin/env bash
# One-command setup for a fresh Mac. Assumes Homebrew is already installed
# (https://brew.sh) — bootstrapping Homebrew itself is left to you, since it
# touches Xcode Command Line Tools and shouldn't run unattended.
#
# What this does:
#   1. Installs GNU Stow via Homebrew if missing.
#   2. Stows every package (nvim, vscode, bash, tmux) into $HOME.
#   3. Installs node: brew (has a bottle) on Apple Silicon, the official
#      nodejs.org tarball on Intel (brew's node has no Intel bottle here and
#      falls back to an hours-long source build — see the nvim/ note in
#      README.md for why).
#   4. Installs VS Code extensions from scripts/vscode-extensions.txt, if the
#      `code` CLI is present.
#   5. Checks whether the homelab (elite-pve / K3s cluster) is reachable, and
#      explains the known gotcha if not — see the note above the check itself.
set -euo pipefail

# `builtin cd` throughout — never plain `cd` — since a caller's shell rc file
# may have redefined `cd` as a function (this repo's own bash/ package does
# exactly that, wrapping it with an `ls` side effect), which would otherwise
# corrupt these command substitutions.
repo_dir="$(builtin cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
builtin cd "$repo_dir"

echo "==> Checking for Homebrew"
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Install it first: https://brew.sh" >&2
  exit 1
fi

echo "==> Installing GNU Stow"
brew list stow >/dev/null 2>&1 || brew install stow

echo "==> Stowing packages"
for package in nvim vscode bash tmux; do
  echo "  - $package"
  stow --restow "$package"
done

echo "==> Setting up node"
arch="$(uname -m)"
if [ "$arch" = "arm64" ]; then
  # Apple Silicon: the node formula ships a real bottle, brew is simplest.
  brew list node >/dev/null 2>&1 || brew install node
else
  # Intel: no bottle for this formula, brew falls back to a from-source
  # build that can run hours. Use the official prebuilt tarball instead.
  #
  # .bash_profile (just stowed above) is the source of truth for which
  # version to install — its PATH export names an exact node-vX.Y.Z-darwin-x64
  # directory. Install whatever version it expects, rather than deciding
  # independently here and risking the two drifting apart.
  node_bin="/usr/local/lib/nodejs"
  target_version="$(grep -oE 'node-v[0-9.]+-darwin-x64' "$HOME/.bash_profile" 2>/dev/null | head -1 | sed 's/^node-//;s/-darwin-x64$//')"

  if [ -z "$target_version" ]; then
    echo "Couldn't find a node-vX.Y.Z-darwin-x64 PATH entry in ~/.bash_profile — fetching latest LTS instead." >&2
    target_version="$(curl -fsSL https://nodejs.org/dist/index.json \
      | grep -m1 '"lts":[^f]' | grep -o '"version": *"[^"]*"' | cut -d'"' -f4)"
  fi

  if ! [ -x "$node_bin/node-${target_version}-darwin-x64/bin/node" ]; then
    tarball="node-${target_version}-darwin-x64.tar.gz"
    tmp_dir="$(mktemp -d)"

    echo "    Downloading official Node.js ${target_version} for darwin-x64"
    curl -fsSL -o "$tmp_dir/$tarball" "https://nodejs.org/dist/${target_version}/${tarball}"

    expected_sha="$(curl -fsSL "https://nodejs.org/dist/${target_version}/SHASUMS256.txt" | grep "$tarball" | awk '{print $1}')"
    actual_sha="$(shasum -a 256 "$tmp_dir/$tarball" | awk '{print $1}')"
    if [ "$expected_sha" != "$actual_sha" ]; then
      echo "Checksum mismatch for $tarball — aborting, not installing." >&2
      exit 1
    fi

    mkdir -p "$node_bin"
    tar -xzf "$tmp_dir/$tarball" -C "$node_bin"
    rm -rf "$tmp_dir"
  fi
fi

echo "==> Installing VS Code extensions"
if command -v code >/dev/null 2>&1; then
  ./scripts/install-vscode-extensions.sh
else
  echo "  code CLI not found — install VS Code first, then run scripts/install-vscode-extensions.sh"
fi

echo "==> Checking homelab reachability (elite-pve / K3s cluster)"
# UniFi Zone-Based Firewall note: this machine's network needs to be in the
# "Secure Zone" (specifically the "Home" network within it) for the
# "ALLOW Home to K3s" rule to apply — that rule is what permits SSH (22) and
# the K3s API (6443) from here into the "Lab" zone (192.168.30.0/24). Without
# it, SSH/kubectl to elite-pve or the K3s nodes will hang (not refuse —
# hang), which looks like a routing problem but is the firewall silently
# dropping the traffic. If this check fails on a genuinely new
# machine/network, that firewall rule (UniFi -> Firewall & Security ->
# Zone-Based Firewall) is the first thing to check, not the Mac's own routing
# table. Fixed once already, 2026-08-30, after two silent-failure mistakes in
# the rule itself (Auto Allow Return Traffic unchecked; both a
# "Match Opposite Port" and a "Match Opposite" protocol toggle checked,
# inverting the match) — see notes/Deploy K3s Kubernetes Cluster — How-To
# Guide.md and the atomic note Cross-VLAN-Firewall-Rules-Need-Source-Port-Any
# in the vault for the full story.
#
# Ping is NOT a valid test here — ICMP is blocked by deliberate network
# config, unrelated to this firewall rule. Use a TCP check instead.
if command -v nc >/dev/null 2>&1 && nc -z -w3 192.168.30.50 22 >/dev/null 2>&1; then
  echo "  elite-pve reachable."
else
  echo "  elite-pve NOT reachable on SSH (192.168.30.50:22) within 3s."
  echo "  If this machine should have homelab access, check the UniFi Zone-Based"
  echo "  Firewall rule described above before assuming a routing problem."
fi

echo "==> Done. Open a new shell (or 'source ~/.bash_profile') to pick up PATH changes."
