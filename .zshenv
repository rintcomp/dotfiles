# ==========================================
# Environment
# ==========================================

typeset -U path PATH

path=(
    "$HOME/.local/bin"
    $path
)

# ==========================================
# Rust / Cargo
# ==========================================

if [[ -r "$HOME/.cargo/env" ]]; then
    source "$HOME/.cargo/env"
fi

export PATH

