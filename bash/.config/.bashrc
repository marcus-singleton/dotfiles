# pyenv - This goes before the Functions below
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# 1. Functions first (so they're available to everything else)
function cd() {
    new_directory="$*";
    if [ $# -eq 0 ]; then
        new_directory=$HOME;
    fi;
    builtin cd "$new_directory" && /bin/ls -lhFG
}

# 2. Prompt initialization (sets up your shell prompt)
eval "$(starship init bash)"

# 3. Shell completions (tab completion features)
source <(op completion bash)

# 4. Aliases last (so they can override functions/commands if needed)
alias ls='ls -G'
alias tree='tree -C'
alias studypy='cd ~/study-python && source .venv/bin/activate && jupyter lab'

source /Users/marcus/.config/op/plugins.sh
