
# ==========================================
# Oh My Zsh
# ==========================================

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME=""
plugins=(git)

source "$ZSH/oh-my-zsh.sh"

# ==========================================
# Prompt
# ==========================================

autoload -U colors && colors
PROMPT='%~%% '

# ==========================================
# Plugins
# ==========================================

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# ==========================================
# Editor
# ==========================================

export EDITOR="nvim"
export VISUAL="nvim"

# ==========================================
# Go
# ==========================================

if command -v go >/dev/null 2>&1; then
    path=("$(go env GOPATH)/bin" $path)
fi

# ==========================================
# Ruby
# ==========================================

if command -v rbenv >/dev/null 2>&1; then
    eval "$(rbenv init - zsh)"
fi

# ==========================================
# Node.js / NVM
# ==========================================

export NVM_DIR="$HOME/.nvm"

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

# ==========================================
# Aliases
# ==========================================

alias s="source ~/.zshrc"
alias ea="ls -lha"
alias mg="glances"
alias m="clear && make clean && make"
alias lg="lazygit"
alias bp='rg --files | fzf | xargs -r -d "\n" bat --style=numbers --color=always --'
alias cf="~/collect_files.sh"
alias v="nvim"
alias wai="whoami"
alias c="clear"

# ==========================================
# Tor
# ==========================================

TOR_CONTEXT="$(openssl rand -hex 16)"

torcurl() {
    command curl \
        --proxy socks5h://127.0.0.1:9050 \
        --proxy-user "${TOR_CONTEXT}:${TOR_CONTEXT}" \
        "$@"
}

