# =========================================================
# EXPORTS — ENVIRONMENT VARIABLES
# =========================================================

export EDITOR="nvim"
export VISUAL="nvim"

# =========================================================
# ANDROID SDK
# =========================================================

export ANDROID_HOME="$HOME/Android/Sdk"

# =========================================================
# PATH — AUTOMATIC DEDUPLICATION
# =========================================================

typeset -U path

path=(
    "$HOME/dev/flutter/bin"
    "$HOME/.local/bin"
    "$HOME/.npm-global/bin"
    "$ANDROID_HOME/cmdline-tools/latest/bin"
    "$ANDROID_HOME/platform-tools"
    "$ANDROID_HOME/emulator"
    $path
)

export PATH

# ---------------------------------------------------------
# LS_COLORS — FALLBACK
# ---------------------------------------------------------

if [[ -z "$LS_COLORS" ]]; then
    export LS_COLORS="di=1;34:ln=1;36:so=1;35:pi=33:ex=1;32:bd=1;33:cd=1;33:su=37;41:sg=30;43:tw=30;42:ow=34;42:st=37;44"
fi
