# Official Node.js build (nodejs.org), not Homebrew — this Mac is Intel/x86_64 and
# the node formula only ships bottles for Apple Silicon, forcing a from-source build.
export PATH="/usr/local/lib/nodejs/node-v24.20.0-darwin-x64/bin:$PATH"

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

# add this to ~/.bash_profile (only if not already present)
if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi

# Use 1Password as SSH agent
export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"

